From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] staging-next fixups
Date: Sat, 11 Sep 2021 14:56:58 +0000
Message-ID: <137344.rc706622783@nixpkgs.nixlore.dev>
In-Reply-To: <137344.rc706605535@nixpkgs.nixlore.dev>
References: <137344@nixpkgs.nixlore.dev> <137344.rc706605535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137344#discussion_r706622783
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/aws-sam-cli/default.nix b/pkgs/development/tools/aws-sam-cli/default.nix
> @@ -44,7 +44,7 @@ python3.pkgs.buildPythonApplication rec {
>        --replace "Flask~=1.1.2" "Flask~=2.0" \
>        --replace "dateparser~=0.7" "dateparser>=0.7" \
>        --replace "docker~=4.2.0" "docker>=4.2.0" \
> -      --replace "requests==" "requests~=" \
> +      --replace "requests==" "requests #" \

This is more similar to the one below it (`==` -> ` #`, than `~=` -> `>=` ). No particular reason other than that.
