From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poppler: remove poppler_gi variant
Date: Mon, 03 Apr 2023 21:33:38 +0000
Message-ID: <223577.rc1156477135@nixpkgs.nixlore.dev>
In-Reply-To: <223577.patch.4fbffe0a9f09@nixpkgs.nixlore.dev>
References: <223577@nixpkgs.nixlore.dev> <223577.patch.4fbffe0a9f09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223577#discussion_r1156477135
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23089,10 +23089,6 @@ with pkgs;
>  
>    poppler = callPackage ../development/libraries/poppler { lcms = lcms2; };

Maybe we should name this `poppler-glib` then.
