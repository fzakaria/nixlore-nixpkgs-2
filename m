From: "evax" <evax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages: init shap at 0.36.0
Date: Thu, 05 Nov 2020 07:39:55 +0000
Message-ID: <102729.rc517844524@nixpkgs.nixlore.dev>
In-Reply-To: <102729.rc517434652@nixpkgs.nixlore.dev>
References: <102729@nixpkgs.nixlore.dev> <102729.rc517434652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102729#discussion_r517844524
X-GitHub-Login: evax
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

@SuperSandro2000 there were tests accessing the network, but also an issue with the C extension not being found during tests, all fixed now, thanks for insisting :)
