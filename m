From: "msfjarvis" <msfjarvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-branchless: add patch for test failures with latest Git
Date: Sun, 24 Jul 2022 05:58:49 +0000
Message-ID: <182370.rc928200568@nixpkgs.nixlore.dev>
In-Reply-To: <182370.rc928198371@nixpkgs.nixlore.dev>
References: <182370@nixpkgs.nixlore.dev> <182370.rc928198371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182370#discussion_r928200568
X-GitHub-Login: msfjarvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-branchless/default.nix b/pkgs/applications/version-management/git-and-tools/git-branchless/default.nix
> @@ -48,6 +48,14 @@ rustPlatform.buildRustPackage rec {
>      "--skip=test_next_ambiguous_interactive"
>    ];
>  
> +  patches = [
> +    (fetchpatch {

Added the comment and rebased the PR.
