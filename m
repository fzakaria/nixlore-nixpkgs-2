From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argononed: init at unstable-2022-03-26
Date: Tue, 05 Apr 2022 13:13:07 +0000
Message-ID: <166988.rc842769451@nixpkgs.nixlore.dev>
In-Reply-To: <166988.rc842152904@nixpkgs.nixlore.dev>
References: <166988@nixpkgs.nixlore.dev> <166988.rc842152904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166988#discussion_r842769451
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -33282,6 +33282,8 @@ with pkgs;
>  
>    ### MISC
>  
> +  argononed = callPackage ../misc/drivers/argononed { };

@Misterio77 Can you fix this? Otherwise LGTM.
