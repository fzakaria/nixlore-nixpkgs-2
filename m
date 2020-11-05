From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.emv: init at 1.0.11
Date: Thu, 05 Nov 2020 00:36:36 +0000
Message-ID: <102846.rc517713203@nixpkgs.nixlore.dev>
In-Reply-To: <102846.rc517712162@nixpkgs.nixlore.dev>
References: <102846@nixpkgs.nixlore.dev> <102846.rc517712162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102846#discussion_r517713203
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-emv/default.nix b/pkgs/development/python-modules/python-emv/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    substituteInPlace setup.py --replace '"argparse",' ""
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://github.com/russss/python-emv";
> +    description = "A Python implementation of the EMV smartcard protocol, used for chip-and-PIN payments";
> +    license = licenses.mit;
> +    maintainers = [ maintainers.lukegb ];

Done.
