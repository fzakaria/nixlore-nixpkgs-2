From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lokinet: init at 0.9.9
Date: Wed, 29 Jun 2022 20:52:01 +0000
Message-ID: <175335.rc910402908@nixpkgs.nixlore.dev>
In-Reply-To: <175335.rc910258713@nixpkgs.nixlore.dev>
References: <175335@nixpkgs.nixlore.dev> <175335.rc910258713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175335#discussion_r910402908
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/lokinet/default.nix b/pkgs/applications/networking/p2p/lokinet/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  version = "0.9.9";
> +
> +  src = fetchFromGitHub {
> +    owner = "oxen-io";
> +    repo = "lokinet";
> +    rev = "v${version}";
> +    sha256 = "AaGsRg9S9Cng9emI/mN09QSOIRbE+x3916clWAwLnRs=";
> +    fetchSubmodules = true;

We could link our version of the library to where the package is expecting it. Especially for security related libraries like openssl or curl this should be done.
