From: "waxlamp" <waxlamp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add a fourth hint for `nix run`
Date: Sat, 14 Aug 2021 22:46:57 +0000
Message-ID: <117842.c898967566@nixpkgs.nixlore.dev>
In-Reply-To: <117842@nixpkgs.nixlore.dev>
References: <117842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117842#issuecomment-898967566
X-GitHub-Login: waxlamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The "right" thing, is often considered a wrapping flake, that imports `nixpkgs` with an appropriate config and re-exposes all of `nixpkgs` package set.
> 
> This is something I do not like though, as it requires a lot of work, especially if you want to have some certain commit of `nixpkgs` or use different branches all the time…
> 
> `--impure` + env-vars is in my opinion usually the easiest and quickest way to test something broken/unfree without having to enable the setting in config/rebuild/switch/rollback on misbehave…

This confirms my own intuition: the "right thing" is some deeper action that is bulky to perform and requires a lot of understanding of theory; the thing that lets me continue being productive in my environment immediately is using the `--impure` flag.
