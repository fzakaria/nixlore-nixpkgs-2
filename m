From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] authoscope: renamed from badtouch
Date: Thu, 24 Jun 2021 11:45:39 +0000
Message-ID: <127953.rc657872867@nixpkgs.nixlore.dev>
In-Reply-To: <127953.patch.eef485e7fd39@nixpkgs.nixlore.dev>
References: <127953@nixpkgs.nixlore.dev> <127953.patch.eef485e7fd39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127953#discussion_r657872867
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1774,6 +1774,10 @@ in
>  
>    atftp = callPackage ../tools/networking/atftp { };
>  
> +  authoscope = callPackage ../tools/security/authoscope {

Please add an entry to aliases.nix.
