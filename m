From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimv: init at unstable-2019-10-31
Date: Sun, 25 Oct 2020 13:35:22 +0000
Message-ID: <101548.rc511598178@nixpkgs.nixlore.dev>
In-Reply-To: <101548.patch.ea0d88824249@nixpkgs.nixlore.dev>
References: <101548@nixpkgs.nixlore.dev> <101548.patch.ea0d88824249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101548#discussion_r511598178
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/vimv/default.nix b/pkgs/tools/misc/vimv/default.nix
> @@ -0,0 +1,23 @@
> +{ stdenv, bash, fetchFromGitHub }:
> +stdenv.mkDerivation {
> +  name = "vimv";

```suggestion
  pname = "vimv";
```
