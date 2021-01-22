From: "hartwork" <hartwork@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-big-picture: 1.0.0 -> 1.1.1
Date: Fri, 22 Jan 2021 10:36:38 +0000
Message-ID: <110201.rc562541327@nixpkgs.nixlore.dev>
In-Reply-To: <110201.rc562477492@nixpkgs.nixlore.dev>
References: <110201@nixpkgs.nixlore.dev> <110201.rc562477492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110201#discussion_r562541327
X-GitHub-Login: hartwork
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-big-picture/default.nix b/pkgs/applications/version-management/git-and-tools/git-big-picture/default.nix
> @@ -1,23 +1,19 @@
> [...]
> +  version = "1.1.1";
>  
> -  src = fetchFromGitHub {
> -    owner = "git-big-picture";
> -    repo = pname;
> -    rev = "v${version}";
> -    sha256 = "14yf71iwgk78nw8w0bpijsnnl4vg3bvxsw3vvypxmbrc1nh0bdha";
> +  src = fetchPypi {

Thanks!
