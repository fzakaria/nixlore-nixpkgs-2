From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use cargoHash in buildRustPackage crates with SRI hashes
Date: Sun, 10 Jan 2021 19:13:43 +0000
Message-ID: <108121.rc554610028@nixpkgs.nixlore.dev>
In-Reply-To: <108121.patch.bac16009ec8f@nixpkgs.nixlore.dev>
References: <108121@nixpkgs.nixlore.dev> <108121.patch.bac16009ec8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108121#discussion_r554610028
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/tree-sitter/default.nix b/pkgs/development/tools/parsing/tree-sitter/default.nix
> @@ -18,7 +18,7 @@ let
>    # 3) run the ./result script that is output by that (it updates ./grammars)
>    version = "0.17.3";
>    sha256 = "sha256-uQs80r9cPX8Q46irJYv2FfvuppwonSS5HVClFujaP+U=";
> -  cargoSha256 = "sha256-fonlxLNh9KyEwCj7G5vxa7cM/DlcHNFbQpp0SwVQ3j4=";
> +  cargoHash = "sha256-fonlxLNh9KyEwCj7G5vxa7cM/DlcHNFbQpp0SwVQ3j4=";

This would need a change in line 65, too.
