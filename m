From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.reedsolo: init at 1.5.4
Date: Sat, 14 Nov 2020 01:12:09 +0000
Message-ID: <103615.rc523317237@nixpkgs.nixlore.dev>
In-Reply-To: <103615.patch.b1dc63d8156a@nixpkgs.nixlore.dev>
References: <103615@nixpkgs.nixlore.dev> <103615.patch.b1dc63d8156a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103615#discussion_r523317237
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/reedsolo/default.nix b/pkgs/development/python-modules/reedsolo/default.nix
> @@ -0,0 +1,17 @@
> [...]
> +    inherit pname version;
> +    sha256 = "09q15ji9iac3nmmxrcdvz8ynldvvqanqy3hs6q3cp327hgf5rcmq";
> +  };
> +
> +  meta = with stdenv.lib; {
> +    description = "A pure-python universal errors-and-erasures Reed-Solomon Codec";
> +    homepage = "https://github.com/tomerfiliba/reedsolomon";
> +    license = licenses.publicDomain;

Please add yourself as a maintainer when adding a new package.

https://nixos.org/manual/nixpkgs/stable/#reviewing-contributions-new-packages
