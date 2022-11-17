From: "jocelynthode" <jocelynthode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taxi: add tests and remove application/backends
Date: Thu, 17 Nov 2022 15:58:11 +0000
Message-ID: <181889.rc1025383572@nixpkgs.nixlore.dev>
In-Reply-To: <181889.rc922897331@nixpkgs.nixlore.dev>
References: <181889@nixpkgs.nixlore.dev> <181889.rc922897331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181889#discussion_r1025383572
X-GitHub-Login: jocelynthode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -29109,8 +29109,6 @@ with pkgs;
>  
>    taxi = callPackage ../applications/networking/ftp/taxi { };
>  
> -  taxi-cli = with python3Packages; toPythonApplication taxi;

Restored package
