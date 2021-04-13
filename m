From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging] tracker: 3.0.3 -> 3.1.1
Date: Tue, 13 Apr 2021 12:57:11 +0000
Message-ID: <118365.rc612421121@nixpkgs.nixlore.dev>
In-Reply-To: <118365.rc606513301@nixpkgs.nixlore.dev>
References: <118365@nixpkgs.nixlore.dev> <118365.rc606513301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118365#discussion_r612421121
X-GitHub-Login: jtojnar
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

Any progress in sending/reporting this upstream?
