From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh-screensaver: init at 2.0.1
Date: Fri, 29 Sep 2023 06:54:55 +0000
Message-ID: <257952.rc1340963205@nixpkgs.nixlore.dev>
In-Reply-To: <257952.r1650167378@nixpkgs.nixlore.dev>
References: <257952@nixpkgs.nixlore.dev> <257952.r1650167378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257952#discussion_r1340963205
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1798,6 +1798,8 @@ with pkgs;
>  
>    gh-markdown-preview = callPackage ../tools/misc/gh-markdown-preview { };
>  
> +  gh-screensaver = callPackage ../tools/misc/gh-screensaver { };

Can you use the new by-name structure? https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name#readme
