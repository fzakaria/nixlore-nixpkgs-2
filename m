From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.cnvkit: Change to use pytest and build on current master
Date: Wed, 10 May 2023 18:26:54 +0000
Message-ID: <231118.rc1190263415@nixpkgs.nixlore.dev>
In-Reply-To: <231118.rc1190261728@nixpkgs.nixlore.dev>
References: <231118@nixpkgs.nixlore.dev> <231118.rc1190261728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231118#discussion_r1190263415
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/apricot-select/default.nix b/pkgs/development/python-modules/apricot-select/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "apricot-select";
> +  version = "0.6.1";
> +
> +  src = fetchFromGitHub {
> +    repo = "apricot";
> +    owner = "jmschrei";
> +    # no tags for recent versions: https://github.com/jmschrei/pomegranate/issues/974

Sorry the URL in the comment points to the wrong issue/repository. Pomegranate has tags and the issue is closed.
