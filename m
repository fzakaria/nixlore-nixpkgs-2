From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gruvbox-material-icons-gtk: init at unstable-2021-07-25
Date: Sun, 28 Aug 2022 20:25:02 +0000
Message-ID: <188402.rc956777446@nixpkgs.nixlore.dev>
In-Reply-To: <188402.patch.acbdc508a876@nixpkgs.nixlore.dev>
References: <188402@nixpkgs.nixlore.dev> <188402.patch.acbdc508a876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188402#discussion_r956777446
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16123,6 +16123,8 @@ with pkgs;
>  
>    easypdkprog = callPackage ../development/embedded/easypdkprog { };
>  
> +  eclint = callPackage ../development/tools/eclint { };
> +

I'm guessing this is merge artifact?
