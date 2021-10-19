From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] electrs: 0.9.0 -> 0.9.1
Date: Tue, 19 Oct 2021 12:24:13 +0000
Message-ID: <142155.rc731808099@nixpkgs.nixlore.dev>
In-Reply-To: <142155.rc731784043@nixpkgs.nixlore.dev>
References: <142155@nixpkgs.nixlore.dev> <142155.rc731784043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142155#discussion_r731808099
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/electrs/default.nix b/pkgs/applications/blockchains/electrs/default.nix
> @@ -9,16 +9,16 @@
> [...]
> +  version = "0.9.1";
>  
>    src = fetchFromGitHub {
>      owner = "romanz";
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "04dqbn2nfzllxfcn3v9vkfy2hn2syihijr575621r1pj65pcgf8y";
> +    hash = "sha256-GDO8iGntQncvdJiDMBJk9GrGF9JToasbLRzju3S0TS0=";

SRI hashes are not brittle but using hash requires code changes in tools whereas sha256 does not require any.
