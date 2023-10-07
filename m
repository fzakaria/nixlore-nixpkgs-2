From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-lambda: 0.18.1 -> 0.21.1
Date: Sat, 07 Oct 2023 07:15:37 +0000
Message-ID: <259528.rc1349477801@nixpkgs.nixlore.dev>
In-Reply-To: <259528.patch.d48011b75d56@nixpkgs.nixlore.dev>
References: <259528@nixpkgs.nixlore.dev> <259528.patch.d48011b75d56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259528#discussion_r1349477801
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-lambda/default.nix b/pkgs/development/tools/rust/cargo-lambda/default.nix
> @@ -14,13 +14,13 @@
> [...]
> +  version = "0.21.1";
>  
>    src = fetchFromGitHub {
>      owner = pname;
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "sha256-un+GQflxhMHCMH5UEeUVsYx59ryn7MR4ApooeOuhccc=";
> +    sha256 = "sha256-QlTAYfd0taXfK370nzqictwK7bZ4bnh1oPBJKZzhnMo=";

non-blocking
```suggestion
    hash = "sha256-QlTAYfd0taXfK370nzqictwK7bZ4bnh1oPBJKZzhnMo=";
```
