From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: add meta.mainProgram
Date: Fri, 25 Aug 2023 11:40:14 +0000
Message-ID: <251340.rc1305549361@nixpkgs.nixlore.dev>
In-Reply-To: <251340.patch.10473353c2d2@nixpkgs.nixlore.dev>
References: <251340@nixpkgs.nixlore.dev> <251340.patch.10473353c2d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251340#discussion_r1305549361
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/webcord/default.nix b/pkgs/applications/networking/instant-messengers/webcord/default.nix
> @@ -84,6 +84,7 @@ buildNpmPackage rec {
>      downloadPage = "https://github.com/SpacingBat3/WebCord/releases";
>      changelog = "https://github.com/SpacingBat3/WebCord/releases/tag/v${version}";
>      license = licenses.mit;
> +    mainProgram = pname;

Do not parameterize `pname`.
