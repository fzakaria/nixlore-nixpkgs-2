From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soundtouch: 2.2 -> 2.3.1 and update the repo URL
Date: Sun, 21 Aug 2022 13:30:58 +0000
Message-ID: <157171.rc950846750@nixpkgs.nixlore.dev>
In-Reply-To: <157171.rc950767479@nixpkgs.nixlore.dev>
References: <157171@nixpkgs.nixlore.dev> <157171.rc950767479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157171#discussion_r950846750
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/soundtouch/default.nix b/pkgs/development/libraries/soundtouch/default.nix
> @@ -1,14 +1,13 @@
> [...]
>    pname = "soundtouch";
> -  version = "2.2";
> +  version = "2.3.1";
>  
> -  src = fetchFromGitLab {
> -    owner = pname;
> -    repo = pname;
> +  src = fetchgit {

fixed, thought fetchFromGitea was only for gitea.com, didn’t consult the docs
