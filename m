From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restool: fix source location
Date: Thu, 06 Apr 2023 16:22:26 +0000
Message-ID: <224975.rc1160014783@nixpkgs.nixlore.dev>
In-Reply-To: <224975.patch.923f28ef4755@nixpkgs.nixlore.dev>
References: <224975@nixpkgs.nixlore.dev> <224975.patch.923f28ef4755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224975#discussion_r1160014783
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/restool/default.nix b/pkgs/os-specific/linux/restool/default.nix
> @@ -1,11 +1,12 @@
> [...]
>    pname = "restool";
>    version = "2.4";
>  
> -  src = fetchgit {
> -    url = "https://source.codeaurora.org/external/qoriq/qoriq-components/restool";
> +  src = fetchFromGitHub {
> +    owner = "nxp-qoriq";
> +    repo="restool";

Please fix the spacing here.
