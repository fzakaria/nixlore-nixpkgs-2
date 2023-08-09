From: "klchen0112" <klchen0112@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] plexamp: add darwin pkgs
Date: Wed, 09 Aug 2023 14:27:11 +0000
Message-ID: <248091.rc1288582916@nixpkgs.nixlore.dev>
In-Reply-To: <248091.rc1288437416@nixpkgs.nixlore.dev>
References: <248091@nixpkgs.nixlore.dev> <248091.rc1288437416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248091#discussion_r1288582916
X-GitHub-Login: klchen0112
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/plexamp/darwin.nix b/pkgs/applications/audio/plexamp/darwin.nix
> @@ -0,0 +1,42 @@
> [...]
> +            sha256 = "sha256-gXJySo/8LwDkyR0mJNou5BD+7oxx6Crmcatf/uyMTjQ=";
> +          }
> +      );
> +
> +  dontPatch = true;
> +  dontConfigure = true;
> +  dontBuild = true;
> +  dontFixup = true;

sorry, t I'm not very familiar with building a nixpkg
