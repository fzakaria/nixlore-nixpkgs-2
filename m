From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-branchless: 0.3.2 -> 0.3.6
Date: Tue, 19 Oct 2021 13:59:35 +0000
Message-ID: <141787.rc731898521@nixpkgs.nixlore.dev>
In-Reply-To: <141787.rc731848633@nixpkgs.nixlore.dev>
References: <141787@nixpkgs.nixlore.dev> <141787.rc731848633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141787#discussion_r731898521
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-branchless/default.nix b/pkgs/applications/version-management/git-and-tools/git-branchless/default.nix
> @@ -13,29 +15,22 @@
> [...]
> +  version = "0.3.6";
>  
>    src = fetchFromGitHub {
>      owner = "arxanas";
>      repo = "git-branchless";
> -    rev = "v${version}";
> -    sha256 = "0pfiyb23ah1h6risrhjr8ky7b1k1f3yfc3z70s92q3czdlrk6k07";
> +    rev = "v${version}-nixos.0";

Fine, whatever. Can this be merged now? It's been four days for a simple version bump.
