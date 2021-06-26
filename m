From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] authoscope: renamed from badtouch
Date: Sat, 26 Jun 2021 06:16:41 +0000
Message-ID: <127953.rc659127000@nixpkgs.nixlore.dev>
In-Reply-To: <127953.rc657872867@nixpkgs.nixlore.dev>
References: <127953@nixpkgs.nixlore.dev> <127953.rc657872867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127953#discussion_r659127000
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1774,6 +1774,10 @@ in
>  
>    atftp = callPackage ../tools/networking/atftp { };
>  
> +  authoscope = callPackage ../tools/security/authoscope {

Alias added. Thanks for the hint.
