From: "ocfox" <ocfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustplayer: init at unstable-2022-12-29
Date: Mon, 09 Oct 2023 08:13:39 +0000
Message-ID: <204763.rc1349983216@nixpkgs.nixlore.dev>
In-Reply-To: <204763@nixpkgs.nixlore.dev>
References: <204763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204763#discussion_r1349983216
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12890,6 +12890,8 @@ with pkgs;
>  
>    rustfilt = callPackage ../development/tools/rust/rustfilt { };
>  
> +  rustplayer = callPackage ../applications/audio/rustplayer { };

Duplicate callPackage
