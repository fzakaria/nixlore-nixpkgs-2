From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libreddit: init at 0.10.1
Date: Sun, 11 Apr 2021 21:12:50 +0000
Message-ID: <113185.rc611246760@nixpkgs.nixlore.dev>
In-Reply-To: <113185.rc611212116@nixpkgs.nixlore.dev>
References: <113185@nixpkgs.nixlore.dev> <113185.rc611212116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113185#discussion_r611246760
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/libreddit/default.nix b/pkgs/servers/libreddit/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +, rustPlatform
> +, fetchFromGitHub
> +, Security
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "libreddit";
> +  version = "0.3.0";

Set to 0.10.1 and added your changes. Thanks a lot.
