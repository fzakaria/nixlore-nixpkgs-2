From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openlp: init at 2.4.6
Date: Tue, 09 Feb 2021 14:26:29 +0000
Message-ID: <91291.rc572927139@nixpkgs.nixlore.dev>
In-Reply-To: <91291.rc572465601@nixpkgs.nixlore.dev>
References: <91291@nixpkgs.nixlore.dev> <91291.rc572465601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91291#discussion_r572927139
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25791,6 +25791,14 @@ in
>  
>    octopus = callPackage ../applications/science/chemistry/octopus { };
>  
> +  openlp = libsForQt514.callPackage ../applications/misc/openlp { };
> +  openlpFull = openlp.override {
> +    pdfSupport = true;

1.5GB is quite a bit. I think it is worth keeping it. Thanks for explaining.
