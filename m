From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dstp: init at 0.3.0
Date: Sat, 13 Nov 2021 07:52:22 +0000
Message-ID: <145475.rc748695280@nixpkgs.nixlore.dev>
In-Reply-To: <145475.rc748663241@nixpkgs.nixlore.dev>
References: <145475@nixpkgs.nixlore.dev> <145475.rc748663241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145475#discussion_r748695280
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/dstp/default.nix b/pkgs/development/tools/dstp/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "1pxzaz2a261lsnbdbr9km1214a4jzq2wgkdfvf9g966gsa4nqfl6";
> +  };
> +
> +  vendorSha256 = "1n1kx4zcskndikjl44vwmckr6x5cv6cacwdwfwjjsf6aqgagpld8";
> +
> +  doCheck = false;

Tests are doing request to known public urls (since this is a tool to perform network diagnostics). I added a comment to clarify that
