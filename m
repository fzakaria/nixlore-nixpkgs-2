From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vencord: 1.5.5 -> 1.5.6
Date: Tue, 10 Oct 2023 16:17:59 +0000
Message-ID: <260250.rc1352862720@nixpkgs.nixlore.dev>
In-Reply-To: <260250.patch.8d2f126b9195@nixpkgs.nixlore.dev>
References: <260250@nixpkgs.nixlore.dev> <260250.patch.8d2f126b9195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260250#discussion_r1352862720
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vencord/default.nix b/pkgs/misc/vencord/default.nix
> @@ -17,7 +17,7 @@ buildNpmPackage rec {
>      owner = "Vendicated";
>      repo = "Vencord";
>      rev = "v${version}";
> -    sha256 = "sha256-W4pu2ivOxqp0KpXjnYQmFyz+nwRptegHlTra2IsRFQ8=";
> +    sha256 = "sha256-0vYnhDy7J+JFg6uMtwK+uQsHtxoXi8QskIqyQm1HsqM=";

non-blocking
```suggestion
    hash = "sha256-0vYnhDy7J+JFg6uMtwK+uQsHtxoXi8QskIqyQm1HsqM=";
```
