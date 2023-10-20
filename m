From: "heywoodlh" <heywoodlh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetporch init at unstable-2023-10-16
Date: Fri, 20 Oct 2023 17:30:45 +0000
Message-ID: <258879.rc1367312938@nixpkgs.nixlore.dev>
In-Reply-To: <258879.rc1365001797@nixpkgs.nixlore.dev>
References: <258879@nixpkgs.nixlore.dev> <258879.rc1365001797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258879#discussion_r1367312938
X-GitHub-Login: heywoodlh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9551,6 +9551,8 @@ with pkgs;
>  
>    jet = callPackage ../development/tools/jet { };
>  
> +  jetporch = callPackage ../tools/admin/jetporch { };
> +

Done! d66749979e721343e7c86693d4490a98d213b9f8
