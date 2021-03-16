From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] professor: init at 2.3.3
Date: Tue, 16 Mar 2021 08:25:07 +0000
Message-ID: <116487.rc594949639@nixpkgs.nixlore.dev>
In-Reply-To: <116487.patch.7adf3f81277a@nixpkgs.nixlore.dev>
References: <116487@nixpkgs.nixlore.dev> <116487.patch.7adf3f81277a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116487#discussion_r594949639
X-GitHub-Login: SuperSandro2000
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

```suggestion
  professor = callPackage ../applications/science/physics/professor { };

```
I think we could replace python with python3 but not that important.
