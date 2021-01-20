From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appeditor: 1.1.0 -> 1.1.1
Date: Wed, 20 Jan 2021 23:00:40 +0000
Message-ID: <108669.rc561364097@nixpkgs.nixlore.dev>
In-Reply-To: <108669.rc553372169@nixpkgs.nixlore.dev>
References: <108669@nixpkgs.nixlore.dev> <108669.rc553372169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108669#discussion_r561364097
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/appeditor/default.nix b/pkgs/applications/misc/appeditor/default.nix
> @@ -15,7 +15,7 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "appeditor";
> -  version = "1.1.0";
> +  version = "1.1.1";
>  
>    src = fetchFromGitHub {
>      owner = "donadigo";

It's trusting the updateScript to work correctly.
