From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.reedsolo: init at 1.5.4
Date: Sun, 15 Nov 2020 14:21:10 +0000
Message-ID: <103615.rc523765256@nixpkgs.nixlore.dev>
In-Reply-To: <103615.rc523317237@nixpkgs.nixlore.dev>
References: <103615@nixpkgs.nixlore.dev> <103615.rc523317237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103615#discussion_r523765256
X-GitHub-Login: yorickvP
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

Done!
