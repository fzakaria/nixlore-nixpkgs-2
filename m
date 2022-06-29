From: "wyndon" <wyndon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lokinet: init at 0.9.9
Date: Wed, 29 Jun 2022 18:32:32 +0000
Message-ID: <175335.rc910281400@nixpkgs.nixlore.dev>
In-Reply-To: <175335.rc910258713@nixpkgs.nixlore.dev>
References: <175335@nixpkgs.nixlore.dev> <175335.rc910258713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175335#discussion_r910281400
X-GitHub-Login: wyndon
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

I don't think so, because I still get this line when using our nlohmann :
```
-- Using the single-header code from /build/source/external/nlohmann/single_include/
```
I'm not sure about pybind11.
