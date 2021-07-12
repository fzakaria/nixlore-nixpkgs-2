From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add a fourth hint for `nix run`
Date: Mon, 12 Jul 2021 11:38:46 +0000
Message-ID: <117842.c878207403@nixpkgs.nixlore.dev>
In-Reply-To: <117842@nixpkgs.nixlore.dev>
References: <117842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117842#issuecomment-878207403
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The "right" thing, is often considered a wrapping flake, that imports `nixpkgs` with an appropriate config and re-exposes all of `nixpkgs` package set.

This is something I do not like though, as it requires a lot of work, especially if you want to have some certain commit of `nixpkgs` or use different branches all the time…

`--impure` + env-vars is in my opinion usually the easiest and quickest way to test something broken/unfree without having to enable the setting in config/rebuild/switch/rollback on misbehave…
