From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging] tracker: 3.0.3 -> 3.1.1
Date: Fri, 02 Apr 2021 23:55:53 +0000
Message-ID: <118365.rc606513301@nixpkgs.nixlore.dev>
In-Reply-To: <118365.patch.1649b632894a@nixpkgs.nixlore.dev>
References: <118365@nixpkgs.nixlore.dev> <118365.patch.1649b632894a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118365#discussion_r606513301
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tracker/default.nix b/pkgs/development/libraries/tracker/default.nix
> @@ -29,20 +29,21 @@
> [...]
>    };
>  
>    patches = [
>      (substituteAll {
>        src = ./fix-paths.patch;
>        inherit asciidoc;
>      })
> +    ./fix-docs.patch

Is there an upstream patch we can fetch instead?
