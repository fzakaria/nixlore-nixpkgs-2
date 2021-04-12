From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Infnoise: init at master
Date: Mon, 12 Apr 2021 00:03:58 +0000
Message-ID: <119081.rc611265809@nixpkgs.nixlore.dev>
In-Reply-To: <119081.rc611194230@nixpkgs.nixlore.dev>
References: <119081@nixpkgs.nixlore.dev> <119081.rc611194230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119081#discussion_r611265809
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/infnoise/default.nix b/pkgs/misc/drivers/infnoise/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  name = "infnoise";
> +
> +  src = fetchFromGitHub {
> +    owner = "13-37-org";
> +    repo = "${name}";
> +    rev = "132683d4b5ce0902468b666cba63baea36e97f0c";
> +    sha256 = "0r8kk8zwy4a4mwfwbq68hq23w88x5v2sf4zkyjizv9kb943mxs08";
> +    leaveDotGit = true;

Can we patch that to use version instead? Leaving dotGit is not fully reproducible.
