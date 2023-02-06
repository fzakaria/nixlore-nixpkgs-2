From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mediaelch: 2.8.16 -> 2.10.0
Date: Mon, 06 Feb 2023 23:16:38 +0000
Message-ID: <215013.rc1098016840@nixpkgs.nixlore.dev>
In-Reply-To: <215013.patch.9773f1847e81@nixpkgs.nixlore.dev>
References: <215013@nixpkgs.nixlore.dev> <215013.patch.9773f1847e81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215013#discussion_r1098016840
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mediaelch/default.nix b/pkgs/applications/misc/mediaelch/default.nix
> @@ -23,13 +23,13 @@ let
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "Komet";
>      repo = "MediaElch";
>      rev = "v${version}";
> -    sha256 = "sha256-9kwU9j8YNF/OmzrQaRAlBpW+t/tIpZJw5+pfEoTmCBA=";
> +    sha256 = "sha256-hipOOG+ibfsJZKLcnB6a5+OOvSs4WUdpEY+RiVKJc+k=";
>      fetchSubmodules = true;

Can we use our quazip?
