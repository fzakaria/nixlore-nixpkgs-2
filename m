From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grpc: 1.47.0 -> 1.48.0
Date: Wed, 20 Jul 2022 07:13:28 +0000
Message-ID: <182157.rc925254272@nixpkgs.nixlore.dev>
In-Reply-To: <182157.patch.9c6b1fbce393@nixpkgs.nixlore.dev>
References: <182157@nixpkgs.nixlore.dev> <182157.patch.9c6b1fbce393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182157#discussion_r925254272
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/grpc/default.nix b/pkgs/development/libraries/grpc/default.nix
> @@ -20,15 +20,15 @@
> [...]
>      # pythonPackages.grpcio-status
>  
>    src = fetchFromGitHub {
>      owner = "grpc";
>      repo = "grpc";
>      rev = "v${version}";
> -    sha256 = "sha256-fMYAos0gQelFMPkpR0DdKr4wPX+nhZSSqeaU4URqgto=";
> +    sha256 = "sha256-cR+K3po/9XpYWe+sRXGwzvNAPChrWzYu5D4ygBTKKIQ=";

```suggestion
    hash = "sha256-cR+K3po/9XpYWe+sRXGwzvNAPChrWzYu5D4ygBTKKIQ=";
```
