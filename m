From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: add meta.mainProgram to many packages
Date: Fri, 01 Apr 2022 22:05:21 +0000
Message-ID: <166865.rc840945798@nixpkgs.nixlore.dev>
In-Reply-To: <166865@nixpkgs.nixlore.dev>
References: <166865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166865#discussion_r840945798
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/docker-credential-helpers/default.nix b/pkgs/tools/admin/docker-credential-helpers/default.nix
> @@ -44,6 +44,7 @@ buildGoPackage rec {
>      homepage = "https://github.com/docker/docker-credential-helpers";
>      license = licenses.mit;
>      maintainers = [ maintainers.marsam ];
> +    mainProgram = "docker-credential-osxkeychain";

should select it depending on the platform
