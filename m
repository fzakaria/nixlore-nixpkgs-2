From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wxGTK31: 3.1.3 -> 3.1.4
Date: Sat, 15 Aug 2020 07:43:26 +0000
Message-ID: <95460.rc470950612@nixpkgs.nixlore.dev>
In-Reply-To: <95460.patch.84a23b936c42@nixpkgs.nixlore.dev>
References: <95460@nixpkgs.nixlore.dev> <95460.patch.84a23b936c42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95460#discussion_r470950612
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wxwidgets/3.1/default.nix b/pkgs/development/libraries/wxwidgets/3.1/default.nix
> @@ -18,7 +18,7 @@ assert withWebKit -> webkitgtk != null;
>  assert assertMsg (withGtk2 -> withWebKit == false) "wxGTK31: You cannot enable withWebKit when using withGtk2.";
>  
>  stdenv.mkDerivation rec {
> -  version = "3.1.3";
> +  version = "3.1.4";

there should be a sha change as well
