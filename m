From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add fetcher: fetchFromSourcehut
Date: Wed, 10 Mar 2021 20:41:31 +0000
Message-ID: <102225.rc591856064@nixpkgs.nixlore.dev>
In-Reply-To: <102225.rc589413616@nixpkgs.nixlore.dev>
References: <102225@nixpkgs.nixlore.dev> <102225.rc589413616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102225#discussion_r591856064
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -475,6 +475,8 @@ in
>  
>    fetchFromSavannah = callPackage ../build-support/fetchsavannah {};
>  
> +  fetchFromSourcehut = callPackage ../build-support/fetchsrht { };

Awesome, thanks! :)
