From: "arjix" <arjix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nengo-gui: init at 0.4.8
Date: Fri, 16 Jul 2021 07:29:32 +0000
Message-ID: <130015.rc671028655@nixpkgs.nixlore.dev>
In-Reply-To: <130015.rc669129573@nixpkgs.nixlore.dev>
References: <130015@nixpkgs.nixlore.dev> <130015.rc669129573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130015#discussion_r671028655
X-GitHub-Login: arjix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4726,6 +4726,8 @@ in {
>  
>    ndtypes = callPackage ../development/python-modules/ndtypes { };
>  
> +  nengo-gui = callPackage ../development/python-modules/nengo-gui { };

it's a front end to a python library with a built-in editor, would applications/science/machine-learning or applications/editors be better suited for that ?
