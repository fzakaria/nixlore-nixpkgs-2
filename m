From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomad_1_3: init at 1.3.0
Date: Wed, 11 May 2022 19:23:32 +0000
Message-ID: <172594.rc870668869@nixpkgs.nixlore.dev>
In-Reply-To: <172594.patch.0041eeba055a@nixpkgs.nixlore.dev>
References: <172594@nixpkgs.nixlore.dev> <172594.patch.0041eeba055a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172594#discussion_r870668869
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8634,7 +8634,7 @@ with pkgs;
>  
>    noip = callPackage ../tools/networking/noip { };
>  
> -  nomad = nomad_1_2;
> +  nomad = nomad_1_3;

```suggestion
  nomad = nomad_1_2;
```
