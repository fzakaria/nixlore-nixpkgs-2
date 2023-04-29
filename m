From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drawio: build from source
Date: Sat, 29 Apr 2023 18:08:46 +0000
Message-ID: <228907.rc1181110616@nixpkgs.nixlore.dev>
In-Reply-To: <228907.rc1181105006@nixpkgs.nixlore.dev>
References: <228907@nixpkgs.nixlore.dev> <228907.rc1181105006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228907#discussion_r1181110616
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/drawio/default.nix b/pkgs/applications/graphics/drawio/default.nix
> @@ -1,104 +1,90 @@
> [...]
>    };
>  
>    nativeBuildInputs = [
> -    autoPatchelfHook
> -    rpmextract
> -    wrapGAppsHook
> -  ];
> +    copyDesktopItems fixup_yarn_lock makeWrapper nodejs yarn

I find it a lot less readable, but I'm happy to defer to you as the original package maintainer.
