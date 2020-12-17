From: "sir4ur0n" <sir4ur0n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zsa: init at unstable-2020-12-16
Date: Thu, 17 Dec 2020 10:26:59 +0000
Message-ID: <91203.rc544977815@nixpkgs.nixlore.dev>
In-Reply-To: <91203.patch.0d0ff21f2f25@nixpkgs.nixlore.dev>
References: <91203@nixpkgs.nixlore.dev> <91203.patch.0d0ff21f2f25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91203#discussion_r544977815
X-GitHub-Login: sir4ur0n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zsa-udev-rules/default.nix b/pkgs/os-specific/linux/zsa-udev-rules/default.nix
> @@ -0,0 +1,33 @@
> +{ stdenv, fetchFromGitHub }:
> +
> +stdenv.mkDerivation {
> +  pname = "zsa-udev-rules";
> +  version = "unstable-2020-06-20";

```suggestion
  version = "unstable-2020-12-16";
```
