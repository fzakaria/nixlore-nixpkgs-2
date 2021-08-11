From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buf: 0.46.0 -> 0.49.0
Date: Wed, 11 Aug 2021 09:40:30 +0000
Message-ID: <132426.rc686668997@nixpkgs.nixlore.dev>
In-Reply-To: <132426.rc686599109@nixpkgs.nixlore.dev>
References: <132426@nixpkgs.nixlore.dev> <132426.rc686599109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132426#discussion_r686668997
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/buf/default.nix b/pkgs/development/tools/buf/default.nix
> @@ -7,16 +7,16 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "bufbuild";
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "sha256-5mjk31HuPNO/RhmMhIm3dAZAED/Kk33ObjC8KbPKRxk=";
> +    sha256 = "sha256-+l7CDqOq2S48tJqcmy60Yi6KaFnj1foQwA2rM2ISfTU=";
>      leaveDotGit = true; # Required by TestWorkspaceGit

I did try just git init just in case but it also requires a commit so yeah patched it out. Git is still a check input though as it is used for another test with no issues
