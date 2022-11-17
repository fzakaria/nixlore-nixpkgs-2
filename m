From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omnisharp-roslyn: 1.39.1 -> 1.39.2
Date: Thu, 17 Nov 2022 22:48:48 +0000
Message-ID: <200921.rc1025812826@nixpkgs.nixlore.dev>
In-Reply-To: <200921.patch.7a7ce7fa949b@nixpkgs.nixlore.dev>
References: <200921@nixpkgs.nixlore.dev> <200921.patch.7a7ce7fa949b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200921#discussion_r1025812826
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/omnisharp-roslyn/default.nix b/pkgs/development/tools/omnisharp-roslyn/default.nix
> @@ -13,13 +13,13 @@ let
> [...]
> +  version = "1.39.2";
>  
>    src = fetchFromGitHub {
>      owner = "OmniSharp";
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "Fd9fS5iSEynZfRwZexDlVndE/zSZdUdugR0VgXXAdmI=";
> +    sha256 = "/MxBdMjPpq3Gwhi/93+JCAI+BuiiWu0n9QThQi+s/kE=";

The prefix of sri hashes should not be stripped
