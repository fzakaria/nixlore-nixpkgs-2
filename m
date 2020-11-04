From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages: init shap at 0.36.0
Date: Wed, 04 Nov 2020 15:38:30 +0000
Message-ID: <102729.rc517434652@nixpkgs.nixlore.dev>
In-Reply-To: <102729.patch.3f50332bc491@nixpkgs.nixlore.dev>
References: <102729@nixpkgs.nixlore.dev> <102729.patch.3f50332bc491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102729#discussion_r517434652
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/shap/default.nix b/pkgs/development/python-modules/shap/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "slundberg";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "1wxnxvbz6avzzfqjfbcqd4v879hvpq4021v31fhdpccr2q317rr9";
> +  };
> +
> +  # tests are accessing the network

Do all of them use network or can we just disable the one or three that fail?
