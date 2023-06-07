From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argc: 1.3.0 -> 1.4.0
Date: Wed, 07 Jun 2023 20:16:14 +0000
Message-ID: <236374.rc1222109633@nixpkgs.nixlore.dev>
In-Reply-To: <236374.rc1221654937@nixpkgs.nixlore.dev>
References: <236374@nixpkgs.nixlore.dev> <236374.rc1221654937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236374#discussion_r1222109633
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/argc/default.nix b/pkgs/development/tools/argc/default.nix
> @@ -6,16 +6,16 @@
> [...]
>  rustPlatform.buildRustPackage rec {
>    pname = "argc";
> -  version = "1.3.0";
> +  version = "1.4.0";
>  
>    src = fetchFromGitHub {
>      owner = "sigoden";
>      repo = pname;

I don't think it matters enough that I would actively change this in existing files, but I've switched to just using string literals for new things I've packaged (also since I've been using nix-init exclusively)
