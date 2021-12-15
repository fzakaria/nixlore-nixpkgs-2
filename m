From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] qscintilla: fix build on darwin
Date: Wed, 15 Dec 2021 17:07:42 +0000
Message-ID: <150595.rc769823654@nixpkgs.nixlore.dev>
In-Reply-To: <150595.rc769725536@nixpkgs.nixlore.dev>
References: <150595@nixpkgs.nixlore.dev> <150595.rc769725536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150595#discussion_r769823654
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9013,7 +9013,15 @@ with pkgs;
>  
>    qprint = callPackage ../tools/text/qprint { };
>  
> -  qscintilla = callPackage ../development/libraries/qscintilla { };
> +  qscintilla = if stdenv.isDarwin then

Thanks -- migrated accordingly.
