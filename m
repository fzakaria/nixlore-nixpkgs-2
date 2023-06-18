From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ory-hydra: init at 2.0.3
Date: Sun, 18 Jun 2023 13:46:42 +0000
Message-ID: <222162.rc1233302083@nixpkgs.nixlore.dev>
In-Reply-To: <222162.rc1233118925@nixpkgs.nixlore.dev>
References: <222162@nixpkgs.nixlore.dev> <222162.rc1233118925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222162#discussion_r1233302083
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -39645,4 +39645,6 @@ with pkgs;
>    udict = callPackage ../applications/misc/udict { };
>  
>    duden = callPackage ../applications/misc/duden { };
> +
> +  ory-hydra = callPackage ../servers/ory-hydra { };

What is the correct location?
