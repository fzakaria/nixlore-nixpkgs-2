From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Cura 5.2.1
Date: Fri, 06 Jan 2023 14:58:45 +0000
Message-ID: <208124.rc1063504374@nixpkgs.nixlore.dev>
In-Reply-To: <208124.rc1058518253@nixpkgs.nixlore.dev>
References: <208124@nixpkgs.nixlore.dev> <208124.rc1058518253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208124#discussion_r1063504374
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/cura/default.nix b/pkgs/applications/misc/cura/default.nix
> @@ -52,7 +67,11 @@ mkDerivation rec {
>  
>    postFixup = ''
>      wrapPythonPrograms
> -    wrapQtApp $out/bin/cura
> +
> +    # find $out/bin

Yes, I've only done the Cura dependencies, not Cura itself.
