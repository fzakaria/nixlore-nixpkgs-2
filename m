From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] electrs: 0.9.0 -> 0.9.1
Date: Tue, 19 Oct 2021 12:04:55 +0000
Message-ID: <142155.rc731792325@nixpkgs.nixlore.dev>
In-Reply-To: <142155.rc731784043@nixpkgs.nixlore.dev>
References: <142155@nixpkgs.nixlore.dev> <142155.rc731784043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142155#discussion_r731792325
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

SRI hashes can be used everywhere. They are understood by nix stable and unstable but using hash is still a bit brittle. For now it would be better to continue to use sha256.
