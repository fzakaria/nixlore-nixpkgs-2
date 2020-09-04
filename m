From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Home assistant plugins: pysqueezebox and yeelight
Date: Fri, 04 Sep 2020 07:28:35 +0000
Message-ID: <96689.rc483438597@nixpkgs.nixlore.dev>
In-Reply-To: <96689.rc479879465@nixpkgs.nixlore.dev>
References: <96689@nixpkgs.nixlore.dev> <96689.rc479879465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96689#discussion_r483438597
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysqueezebox/default.nix b/pkgs/development/python-modules/pysqueezebox/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +  version = "0.4.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "02d73e98314a63a38c314d40942a0b098fb59d2f08ac39b2627cfa73f785cf0d";
> +  };
> +
> +  doCheck = false;

[According to the dev](https://github.com/rajlaud/pysqueezebox/pull/2#issuecomment-684119583), the tests are a work in progress. That's why they are not included.
