From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] singularity: 3.6.3 -> 3.6.4
Date: Sun, 18 Oct 2020 08:52:51 +0000
Message-ID: <100777.rc507049490@nixpkgs.nixlore.dev>
In-Reply-To: <100777.patch.8a788b858799@nixpkgs.nixlore.dev>
References: <100777@nixpkgs.nixlore.dev> <100777.patch.8a788b858799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100777#discussion_r507049490
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/singularity/default.nix b/pkgs/applications/virtualization/singularity/default.nix
> @@ -18,11 +18,11 @@ with lib;
> [...]
>    pname = "singularity";
> -  version = "3.6.3";
> +  version = "3.6.4";
>  
>    src = fetchurl {
>      url = "https://github.com/hpcng/singularity/releases/download/v${version}/singularity-${version}.tar.gz";
> -    sha256 = "1zd29s8lggv4x5xracgzywayg1skl9qc2bqh1zdxh1wrg9sqbadi";
> +    sha256 = "cSM6gda7TWhtjcY2s+PpYqNy9UABkhyJoSsGLO/Z558=";

Can you please give sha256 in the same format as the old version.
