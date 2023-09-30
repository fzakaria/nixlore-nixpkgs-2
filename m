From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arjun: init at 2.2.1
Date: Sat, 30 Sep 2023 16:39:06 +0000
Message-ID: <258183.rc1341985685@nixpkgs.nixlore.dev>
In-Reply-To: <258183.patch.66fbe7fa459e@nixpkgs.nixlore.dev>
References: <258183@nixpkgs.nixlore.dev> <258183.patch.66fbe7fa459e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258183#discussion_r1341985685
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -266,6 +266,8 @@ with pkgs;
>  
>    altserver-linux = callPackage ../tools/misc/altserver-linux { };
>  
> +  arjun = callPackage ../tools/security/arjun { };

New packages should go under `pkgs/by-name`.
