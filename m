From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plater: init at 2020-07-30
Date: Fri, 06 Nov 2020 11:39:35 +0000
Message-ID: <102995.rc518697444@nixpkgs.nixlore.dev>
In-Reply-To: <102995.patch.5cd0d6d710d1@nixpkgs.nixlore.dev>
References: <102995@nixpkgs.nixlore.dev> <102995.patch.5cd0d6d710d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102995#discussion_r518697444
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -22989,6 +22989,8 @@ in
>  
>    pistol = callPackage ../tools/misc/pistol { };
>  
> +  plater = callPackage ../applications/misc/plater { };

```suggestion
  plater = libsForQt5.callPackage ../applications/misc/plater { };
```
