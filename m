From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {matrix-synapse-tools.matrix-synapse-diskspace-janitor,nixos/matrix-synapse-diskspace-janitor}: init
Date: Mon, 27 Feb 2023 21:24:54 +0000
Message-ID: <218145.rc1119328008@nixpkgs.nixlore.dev>
In-Reply-To: <218145.rc1118981254@nixpkgs.nixlore.dev>
References: <218145@nixpkgs.nixlore.dev> <218145.rc1118981254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218145#discussion_r1119328008
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -356,6 +356,7 @@ in
>        rstudio-server = 324;
>        localtimed = 325;
>        automatic-timezoned = 326;
> +      synapse-diskspace-janitor = 400; # TODO: change to next sequential before merge!!!!!!!!!!!!!

Yes, I tried that, but systemd gave us obscure errors for the `start` task:

```
Feb 25 03:37:48 bokkusu systemd[1]: matrix-synapse-diskspace-janitor.service: Failed to run 'start' task: Invalid argument
Feb 25 03:37:48 bokkusu systemd[1]: matrix-synapse-diskspace-janitor.service: Failed with result 'resources'.
```
