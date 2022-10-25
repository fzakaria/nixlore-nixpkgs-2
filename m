From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Dissallow underscore in python pkg attribute
Date: Tue, 25 Oct 2022 12:19:02 +0000
Message-ID: <197228.rc1004413496@nixpkgs.nixlore.dev>
In-Reply-To: <197228.patch.19d0f2610df3@nixpkgs.nixlore.dev>
References: <197228@nixpkgs.nixlore.dev> <197228.patch.19d0f2610df3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197228#discussion_r1004413496
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8225,7 +8225,7 @@ with pkgs;
>  
>    kexec-tools = callPackage ../os-specific/linux/kexec-tools { };
>  
> -  keepkey_agent = with python3Packages; toPythonApplication keepkey_agent;

Those should all get aliases, too.
