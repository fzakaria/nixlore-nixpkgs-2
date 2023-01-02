From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crc: 2.6.0 -> 2.11.0
Date: Mon, 02 Jan 2023 23:30:55 +0000
Message-ID: <205126.rc1060210999@nixpkgs.nixlore.dev>
In-Reply-To: <205126.patch.4fbb05b321c9@nixpkgs.nixlore.dev>
References: <205126@nixpkgs.nixlore.dev> <205126.patch.4fbb05b321c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205126#discussion_r1060210999
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/crc/default.nix b/pkgs/applications/networking/cluster/crc/default.nix
> @@ -10,20 +10,23 @@
> [...]
>  buildGoModule rec {
> -  version = "2.6.0";
> +  version = "2.11.0";
>    pname = "crc";
> -  gitCommit = "6b954d40ec3280ca63e825805503d4414a3ff55b";
> +  gitCommit = "a5f90a25abcacd4aa334490f0d204329abeaa691";
> +  modRoot = "cmd/crc";
> +

```suggestion
```
