From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomecast: 1.9.11 -> unstable-2022-04-23
Date: Wed, 22 Feb 2023 09:15:26 +0000
Message-ID: <180342.rc1114041005@nixpkgs.nixlore.dev>
In-Reply-To: <180342.patch.fc365c259e32@nixpkgs.nixlore.dev>
References: <180342@nixpkgs.nixlore.dev> <180342.patch.fc365c259e32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180342#discussion_r1114041005
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/gnomecast/default.nix b/pkgs/applications/video/gnomecast/default.nix
> @@ -1,13 +1,14 @@
> [...]
>  buildPythonApplication rec {
>    pname = "gnomecast";
>    version = "1.9.11";
>  
> -  src = fetchPypi {
> -    inherit pname version;
> -    sha256 = "4d8cd7a71f352137252c5a9ee13475bd67fb99594560ecff1efb0f718d8bbaac";
> +  src = fetchgit {

Please use fethcFromGithub
