From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] professor: init at 2.3.3
Date: Tue, 16 Mar 2021 15:17:19 +0000
Message-ID: <116487.rc595270853@nixpkgs.nixlore.dev>
In-Reply-To: <116487.rc594949639@nixpkgs.nixlore.dev>
References: <116487@nixpkgs.nixlore.dev> <116487.rc594949639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116487#discussion_r595270853
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -28281,6 +28281,10 @@ in
>  
>    elmerfem = callPackage ../applications/science/physics/elmerfem {};
>  
> +  professor = callPackage ../applications/science/physics/professor {
> +    python = python3;
> +  };
> +

Right, I was going for python2 compatibility before I knew that py3-only iminuit was a dependency.
