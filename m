From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ufiformat: init at 0.9.9
Date: Sun, 19 Jun 2022 20:43:19 +0000
Message-ID: <178271.rc901155324@nixpkgs.nixlore.dev>
In-Reply-To: <178271.patch.d678accdf871@nixpkgs.nixlore.dev>
References: <178271@nixpkgs.nixlore.dev> <178271.patch.d678accdf871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178271#discussion_r901155324
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/ufiformat/default.nix b/pkgs/tools/system/ufiformat/default.nix
> @@ -0,0 +1,27 @@
> +{ stdenv
> +, e2fsprogs
> +, fetchFromGitHub
> +, lib
> +}: stdenv.mkDerivation {

```suggestion
, lib
}:

stdenv.mkDerivation {
```
