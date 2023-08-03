From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bat: add `meta.mainProgram`
Date: Thu, 03 Aug 2023 10:39:22 +0000
Message-ID: <246943.rc1283012898@nixpkgs.nixlore.dev>
In-Reply-To: <246943.patch.01b647a8afeb@nixpkgs.nixlore.dev>
References: <246943@nixpkgs.nixlore.dev> <246943.patch.01b647a8afeb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246943#discussion_r1283012898
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/bat/default.nix b/pkgs/tools/misc/bat/default.nix
> @@ -16,7 +16,7 @@ rustPlatform.buildRustPackage rec {
>  
>    src = fetchFromGitHub {
>      owner = "sharkdp";
> -    repo = pname;
> +    repo = "bat";

is there a specific reason for this change? `repo = pname` seems to be a very common pattern
