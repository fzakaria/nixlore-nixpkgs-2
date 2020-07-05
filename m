From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoxide: 0.4.1 -> 0.4.3
Date: Sun, 05 Jul 2020 01:10:11 +0000
Message-ID: <92250.rc449819207@nixpkgs.nixlore.dev>
In-Reply-To: <92250.patch.ee33c731b59f@nixpkgs.nixlore.dev>
References: <92250@nixpkgs.nixlore.dev> <92250.patch.ee33c731b59f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92250#discussion_r449819207
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/zoxide/default.nix b/pkgs/tools/misc/zoxide/default.nix
> @@ -1,28 +1,31 @@
> [...]
>  , fetchFromGitHub
>  , rustPlatform
> -, withFzf ? true, fzf
> +, withFzf ? true
> +, fzf
>  }:
> -
> -rustPlatform.buildRustPackage rec {

just curious, why do you prefer `let` over `rec`?
