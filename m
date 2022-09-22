From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Thu, 22 Sep 2022 11:41:10 +0000
Message-ID: <192285.rc977550142@nixpkgs.nixlore.dev>
In-Reply-To: <192285.patch.a6f1bae94614@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev> <192285.patch.a6f1bae94614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#discussion_r977550142
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/akkoma/default.nix b/pkgs/servers/akkoma/default.nix
> @@ -0,0 +1,200 @@
> [...]
> +, ...
> +}:
> +
> +beamPackages.mixRelease rec {
> +  pname = "pleroma";
> +  version = "3.1.0";
> +
> +  src = fetchgit {

This could use fetchFromGitea
