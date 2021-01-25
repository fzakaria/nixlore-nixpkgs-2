From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/build-support: stdenv.lib -> lib
Date: Mon, 25 Jan 2021 02:31:26 +0000
Message-ID: <110655.rc563432129@nixpkgs.nixlore.dev>
In-Reply-To: <110655.patch.9777437cf67f@nixpkgs.nixlore.dev>
References: <110655@nixpkgs.nixlore.dev> <110655.patch.9777437cf67f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110655#discussion_r563432129
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
> @@ -6,7 +6,7 @@
>  # compiler and the linker just "work".
>  
>  { name ? ""
> -, stdenvNoCC
> +, lib, stdenvNoCC

```suggestion
, lib
, stdenvNoCC
```
