From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clickup: init at 3.1.2
Date: Mon, 02 Jan 2023 11:09:45 +0000
Message-ID: <208733.rc1059968561@nixpkgs.nixlore.dev>
In-Reply-To: <208733.patch.b0bc2c7339c2@nixpkgs.nixlore.dev>
References: <208733@nixpkgs.nixlore.dev> <208733.patch.b0bc2c7339c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208733#discussion_r1059968561
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3879,6 +3879,8 @@ with pkgs;
>  
>    clickgen = with python3Packages; toPythonApplication clickgen;
>  
> +  clickup = callPackage ../applications/office/clickup { };
> +

```suggestion
 
```
