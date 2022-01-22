From: "StephenWithPH" <StephenWithPH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pydrive2: init at 1.10.0
Date: Sat, 22 Jan 2022 20:36:06 +0000
Message-ID: <97415.rc790182516@nixpkgs.nixlore.dev>
In-Reply-To: <97415.rc789883553@nixpkgs.nixlore.dev>
References: <97415@nixpkgs.nixlore.dev> <97415.rc789883553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97415#discussion_r790182516
X-GitHub-Login: StephenWithPH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydrive2/default.nix b/pkgs/development/python-modules/pydrive2/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  src = fetchPypi {
> +    pname = "PyDrive2";
> +    inherit version;
> +    sha256 = "1av3fkbq8xvrvshy8yiq6ysllwll1mfcaspv4aww1xhyzys1kggp";
> +  };
> +
> +  # the tests require GCP credentials
> +  doCheck = false;

fixed in decb45313390f19369ceeea3d34700add2c10700
