From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zchunk: fix build on darwin
Date: Thu, 14 Jul 2022 20:36:58 +0000
Message-ID: <181511.rc921550489@nixpkgs.nixlore.dev>
In-Reply-To: <181511.patch.3ad87b453730@nixpkgs.nixlore.dev>
References: <181511@nixpkgs.nixlore.dev> <181511.patch.3ad87b453730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181511#discussion_r921550489
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/zchunk/default.nix b/pkgs/development/libraries/zchunk/default.nix
> @@ -20,6 +21,13 @@ stdenv.mkDerivation rec {
>      hash = "sha256-7H1WF5VkpA65xCdEa0Sw4r4jj+kGhDVCMr5AeE+3Ii4=";
>    };
>  
> +  # unbreak on darwin by finding argp-standaline

typo: argp-standalone
