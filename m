From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] openssh: 8.8p1 -> 8.9p1
Date: Wed, 23 Feb 2022 19:35:36 +0000
Message-ID: <161569.rc813249975@nixpkgs.nixlore.dev>
In-Reply-To: <161569.patch.0269c10d747b@nixpkgs.nixlore.dev>
References: <161569@nixpkgs.nixlore.dev> <161569.patch.0269c10d747b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161569#discussion_r813249975
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2205.section.md b/nixos/doc/manual/release-notes/rl-2205.section.md
> @@ -113,6 +113,8 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - `services.kubernetes.scheduler.{port,address}` now set `--secure-port` and `--bind-address` instead of `--port` and `--address`, since the former have been deprecated and are no longer functional in kubernetes>=1.23. Ensure that you are not relying on the insecure behaviour before upgrading.
>  
> +- `openssh` has been update to 8.9p1, changing the FIDO security key middleware interface

```suggestion
- `openssh` has been update to 8.9p1, changing the FIDO security key middleware interface.
```
