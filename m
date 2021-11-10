From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apkeep: init at 0.6.0
Date: Wed, 10 Nov 2021 00:48:06 +0000
Message-ID: <144584.rc746161113@nixpkgs.nixlore.dev>
In-Reply-To: <144584.patch.46d85da10e1f@nixpkgs.nixlore.dev>
References: <144584@nixpkgs.nixlore.dev> <144584.patch.46d85da10e1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144584#discussion_r746161113
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23771,6 +23771,8 @@ with pkgs;
>  
>    apache-directory-studio = callPackage ../applications/networking/apache-directory-studio {};
>  
> +  apkeep = callPackage ../tools/misc/apkeep/default.nix {};

```suggestion
  apkeep = callPackage ../tools/misc/apkeep { };
```
