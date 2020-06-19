From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.srvlookup: init at 2.0.0
Date: Fri, 19 Jun 2020 03:49:29 +0000
Message-ID: <90087.rc442616334@nixpkgs.nixlore.dev>
In-Reply-To: <90087.rc439693558@nixpkgs.nixlore.dev>
References: <90087@nixpkgs.nixlore.dev> <90087.rc439693558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90087#discussion_r442616334
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/srvlookup/default.nix b/pkgs/development/python-modules/srvlookup/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  version = "2.0.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1zf1v04zd5phabyqh0nhplr5a8vxskzfrzdh4akljnz1yk2n2a0b";
> +  };
> +
> +  buildInputs = [ dnspython ];

@jonringer thanks for spotting this. Seems I missed the notification for this comment. Fixed. PTAL.
