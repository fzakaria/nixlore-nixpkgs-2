From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/build-support: stdenv.lib -> lib
Date: Mon, 25 Jan 2021 02:31:09 +0000
Message-ID: <110655.rc563432084@nixpkgs.nixlore.dev>
In-Reply-To: <110655.patch.9777437cf67f@nixpkgs.nixlore.dev>
References: <110655@nixpkgs.nixlore.dev> <110655.patch.9777437cf67f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110655#discussion_r563432084
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/release/ant-build.nix b/pkgs/build-support/release/ant-build.nix
> @@ -1,6 +1,6 @@
>  { src
>  , pkgs
> -, stdenv ? pkgs.stdenv
> +, lib, stdenv ? pkgs.stdenv

```suggestion
, lib
, stdenv ? pkgs.stdenv
```
