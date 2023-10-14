From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codeium: init at 1.2.104
Date: Sat, 14 Oct 2023 12:10:05 +0000
Message-ID: <261029.rc1359347995@nixpkgs.nixlore.dev>
In-Reply-To: <261029@nixpkgs.nixlore.dev>
References: <261029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261029#discussion_r1359347995
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -42097,4 +42097,6 @@ with pkgs;
>    };
>  
>    code-maat = callPackage ../development/tools/code-maat {};
> +
> +  codeium = callPackage ../development/tools/codeium { };

if you follow the recent pattern https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/README.md you dont need this
