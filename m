From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Lemmy UI: init at 0.12.2
Date: Thu, 09 Sep 2021 15:14:57 +0000
Message-ID: <137186.rc705445289@nixpkgs.nixlore.dev>
In-Reply-To: <137186.rc705436263@nixpkgs.nixlore.dev>
References: <137186@nixpkgs.nixlore.dev> <137186.rc705436263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137186#discussion_r705445289
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20013,10 +20013,12 @@ with pkgs;
>  
>    leafnode = callPackage ../servers/news/leafnode { };
>  
> -  lemmy = callPackage ../servers/web-apps/lemmy {

the package was added a couple of weeks ago though, I think we can save an alias here.
