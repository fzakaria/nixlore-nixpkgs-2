From: "jorsn" <jorsn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openlp: init at 2.4.6
Date: Tue, 09 Feb 2021 20:30:13 +0000
Message-ID: <91291.rc573214470@nixpkgs.nixlore.dev>
In-Reply-To: <91291.rc573180017@nixpkgs.nixlore.dev>
References: <91291@nixpkgs.nixlore.dev> <91291.rc573180017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91291#discussion_r573214470
X-GitHub-Login: jorsn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -27479,6 +27479,14 @@ in
>  
>    octopus = callPackage ../applications/science/chemistry/octopus { };
>  
> +  openlp = libsForQt5.callPackage ../applications/misc/openlp { };
> +  openlpFull = openlp.override {

(I got the potential packages by `grep Full pkgs/top-level/*.nix`)
