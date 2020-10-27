From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.diagrams: init at 0.17.0
Date: Tue, 27 Oct 2020 16:40:41 +0000
Message-ID: <101533.rc512852192@nixpkgs.nixlore.dev>
In-Reply-To: <101533@nixpkgs.nixlore.dev>
References: <101533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101533#discussion_r512852192
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3145,6 +3145,8 @@ in
>  
>    dev86 = callPackage ../development/compilers/dev86 { };
>  
> +  diagrams = with python3.pkgs; toPythonApplication diagrams;

@jonringer I just wonder, is it good practice to duplicate python packages listed in python-packages.nix that have some cli tools to all-packages.nix?
