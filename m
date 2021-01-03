From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] badchars: init at 0.4.0
Date: Sun, 03 Jan 2021 12:46:19 +0000
Message-ID: <108110.rc551001583@nixpkgs.nixlore.dev>
In-Reply-To: <108110.rc550792953@nixpkgs.nixlore.dev>
References: <108110@nixpkgs.nixlore.dev> <108110.rc550792953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108110#discussion_r551001583
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/badchars/default.nix b/pkgs/tools/security/badchars/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    sha256 = "1xqki8qnfwl97d60xj69alyzwa1mnfbwki25j0vhvhb05varaxz2";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace setup.py --replace "argparse" ""
> +  '';
> +
> +  # no tests are available and no module to install

Updated to reflect that it's not a module but only  a script.
