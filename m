From: "luc65r" <luc65r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add fetcher: fetchFromSourcehut
Date: Mon, 08 Mar 2021 14:42:28 +0000
Message-ID: <102225.rc589472069@nixpkgs.nixlore.dev>
In-Reply-To: <102225.rc589413616@nixpkgs.nixlore.dev>
References: <102225@nixpkgs.nixlore.dev> <102225.rc589413616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102225#discussion_r589472069
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -475,6 +475,8 @@ in
>  
>    fetchFromSavannah = callPackage ../build-support/fetchsavannah {};
>  
> +  fetchFromSourcehut = callPackage ../build-support/fetchsrht { };

> Anything left to change/improve/review?

No, I guess it's ready.
