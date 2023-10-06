From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kustomize-sops: 4.2.1 -> 4.2.3
Date: Fri, 06 Oct 2023 18:10:44 +0000
Message-ID: <259427.rc1349167464@nixpkgs.nixlore.dev>
In-Reply-To: <259427.patch.1a275257e073@nixpkgs.nixlore.dev>
References: <259427@nixpkgs.nixlore.dev> <259427.patch.1a275257e073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259427#discussion_r1349167464
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kustomize/kustomize-sops.nix b/pkgs/development/tools/kustomize/kustomize-sops.nix
> @@ -2,16 +2,16 @@
> [...]
> +  version = "4.2.3";
>  
>    src = fetchFromGitHub {
>      owner = "viaduct-ai";
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "sha256-Jm4mA91fyXQ8eScvRGDAmCBFVqT2GP57XIBZQo/bApg=";
> +    sha256 = "sha256-dtfs2hUC1Y0N5R/qYrW/bQ+w1X95rgNjo3e9FBKnkvg=";

(non-blocking)
```suggestion
    hash = "sha256-dtfs2hUC1Y0N5R/qYrW/bQ+w1X95rgNjo3e9FBKnkvg=";
```
