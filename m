From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-nuke: init at 2.14.0
Date: Mon, 04 Jan 2021 19:38:42 +0000
Message-ID: <108420.rc551525812@nixpkgs.nixlore.dev>
In-Reply-To: <108420.patch.2bb0558d0af2@nixpkgs.nixlore.dev>
References: <108420@nixpkgs.nixlore.dev> <108420.patch.2bb0558d0af2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108420#discussion_r551525812
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -967,6 +967,8 @@ in
>  
>    aws-google-auth = python3Packages.callPackage ../tools/admin/aws-google-auth { };
>  
> +  aws-nuke= python3Packages.callPackage ../tools/admin/aws-nuke { };

```suggestion
  aws-nuke = python3Packages.callPackage ../tools/admin/aws-nuke { };
```
