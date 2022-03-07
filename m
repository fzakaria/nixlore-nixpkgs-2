From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: add ofek
Date: Mon, 07 Mar 2022 04:12:21 +0000
Message-ID: <163088.rc820367665@nixpkgs.nixlore.dev>
In-Reply-To: <163088.r901215508@nixpkgs.nixlore.dev>
References: <163088@nixpkgs.nixlore.dev> <163088.r901215508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163088#discussion_r820367665
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hatchling/default.nix b/pkgs/development/python-modules/hatchling/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "942b34e454ce3be5b03139e0a198ba8ebc08a6095d345fe829b1ae92e9326c2c";
> +  };
> +
> +  nativeBuildInputs = [
> +    intreehooks

https://github.com/takluyver/intreehooks readme says this is obsolete?
