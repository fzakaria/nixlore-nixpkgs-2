From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] charge-lnd: init at 0.1.2
Date: Wed, 26 May 2021 09:34:43 +0000
Message-ID: <124436.rc639561067@nixpkgs.nixlore.dev>
In-Reply-To: <124436.rc639329904@nixpkgs.nixlore.dev>
References: <124436@nixpkgs.nixlore.dev> <124436.rc639329904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124436#discussion_r639561067
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/charge-lnd.nix b/pkgs/applications/blockchains/charge-lnd.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  # there are no tests and running the binary needs config
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Simple policy-based fee manager for lightning network daemon";
> +    homepage = "https://github.com/accumulator/charge-lnd";
> +    license = licenses.gpl2;

Looks like gpl2Plus according to [setup.py](https://github.com/accumulator/charge-lnd/blob/master/setup.py#L14). Fixed in c2e66a2.
