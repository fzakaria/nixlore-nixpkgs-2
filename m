From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages: refactor
Date: Tue, 05 Jan 2021 08:34:46 +0000
Message-ID: <105877.rc551785279@nixpkgs.nixlore.dev>
In-Reply-To: <105877.rc550700400@nixpkgs.nixlore.dev>
References: <105877@nixpkgs.nixlore.dev> <105877.rc550700400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105877#discussion_r551785279
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/mathcomp-finmap/default.nix b/pkgs/development/coq-modules/mathcomp-finmap/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    "1.0.0".sha256          = "0sah7k9qm8sw17cgd02f0x84hki8vj8kdz7h15i7rmz08rj0whpa";
> +  };
> +
> +  propagatedBuildInputs = [ mathcomp.ssreflect ];
> +
> +  meta = {
> +    description = "A finset and finmap library";
> +    homepage = "https://github.com/math-comp/finmap";

Alright!
