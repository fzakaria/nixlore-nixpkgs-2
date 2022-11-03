From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenSSL 3 planned critical bugfix coming Tuesday (2022-11-01)
Date: Thu, 03 Nov 2022 11:08:31 +0000
Message-ID: <198505.c1301943100@nixpkgs.nixlore.dev>
In-Reply-To: <198505@nixpkgs.nixlore.dev>
References: <198505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198505#issuecomment-1301943100
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This timeline is focused on the current released version of NixOS, leaving away the `darwin` and `nixos-unstable` parts away for simplicity.

That makes a lot of sense, but I was still curious, so here goes for `nixos-unstable`:
* `2022-11-01 15:48 UTC` - PR [merged](https://github.com/NixOS/nixpkgs/pull/198999#event-7714688793) after build passed (as above)
* `2022-11-02 08:33 UTC` noticed excessive breakage on darwin, 70ca403dc22e97fb4b73ab74af29e1c8a1f45f69 added by @vcunat 
* `2022-11-02 16:32 UTC` fix for quictls by @LeSuisse [merged](https://github.com/NixOS/nixpkgs/pull/199184) by @vcunat 
* `2022-11-02 16:34 UTC` `staging-next` [merged](https://github.com/NixOS/nixpkgs/pull/198236) into `master`
* `2022-11-02 21:05 UTC` `nixos-unstable-small` channel bump (according to https://channels.nix.gsc.io/ - though perhaps there's a more accurate data source for this?)

I'm sure it'd have been even faster when the vulnerability had turned out to be more serious.
