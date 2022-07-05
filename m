From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord-development: init at {0.0.202,0.0.8759}
Date: Tue, 05 Jul 2022 18:31:43 +0000
Message-ID: <179212.rc914089751@nixpkgs.nixlore.dev>
In-Reply-To: <179212.rc914086385@nixpkgs.nixlore.dev>
References: <179212@nixpkgs.nixlore.dev> <179212.rc914086385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179212#discussion_r914089751
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -35363,6 +35363,10 @@ with pkgs;
>      branch = "canary";
>    };
>  
> +  discord-development = callPackage ../applications/networking/instant-messengers/discord {
> +    branch = "development";
> +  };
> +

Why does double `callPackage` break, if I may ask?
