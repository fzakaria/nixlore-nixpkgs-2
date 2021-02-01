From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmux-mem-cpu-load: init at 3.4.0
Date: Mon, 01 Feb 2021 21:07:21 +0000
Message-ID: <111609.rc568139829@nixpkgs.nixlore.dev>
In-Reply-To: <111609.patch.e0a08e98c0bc@nixpkgs.nixlore.dev>
References: <111609@nixpkgs.nixlore.dev> <111609.patch.e0a08e98c0bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111609#discussion_r568139829
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tmux-mem-cpu-load/default.nix b/pkgs/tools/misc/tmux-mem-cpu-load/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, fetchgit, cmake }:
> +
> +stdenv.mkDerivation {
> +  pname = "tmux-mem-cpu-load";
> +  version = "v3.4.0";

```suggestion
  version = "3.4.0";
```
