From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mupdf: 1.17.0 -> 1.18.0, pymupdf: 1.17.6 -> 1.18.0, llpp 32 -> 33
Date: Sun, 18 Oct 2020 11:53:55 +0000
Message-ID: <100441.rc507113957@nixpkgs.nixlore.dev>
In-Reply-To: <100441.rc506962696@nixpkgs.nixlore.dev>
References: <100441@nixpkgs.nixlore.dev> <100441.rc506962696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100441#discussion_r507113957
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -22488,6 +22488,7 @@ in
>    pdfsam-basic = callPackage ../applications/misc/pdfsam-basic { };
>  
>    mupdf = callPackage ../applications/misc/mupdf { };
> +  mupdf-1-17 = callPackage ../applications/misc/mupdf/mupdf-1-17.nix { };

PR updated.
