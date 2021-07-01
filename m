From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helm-secrets: 3.7.0 -> 3.8.1
Date: Thu, 01 Jul 2021 20:34:05 +0000
Message-ID: <128805.rc662575560@nixpkgs.nixlore.dev>
In-Reply-To: <128805.rc661886646@nixpkgs.nixlore.dev>
References: <128805@nixpkgs.nixlore.dev> <128805.rc661886646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128805#discussion_r662575560
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/helm/plugins/helm-secrets.nix b/pkgs/applications/networking/cluster/helm/plugins/helm-secrets.nix
> @@ -2,7 +2,7 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "helm-secrets";
> -  version = "3.7.0";
> +  version = "3.8.1";
>  
>    src = fetchFromGitHub {
>      owner = "jkroepke";

common issue with FOD, hash defines it, not anything else. You need to invalidate it to get a new one
