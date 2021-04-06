From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pmbootstrap: init at 1.30.0
Date: Tue, 06 Apr 2021 18:41:56 +0000
Message-ID: <118444.rc608094924@nixpkgs.nixlore.dev>
In-Reply-To: <118444.rc606758270@nixpkgs.nixlore.dev>
References: <118444@nixpkgs.nixlore.dev> <118444.rc606758270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118444#discussion_r608094924
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pmbootstrap/default.nix b/pkgs/tools/misc/pmbootstrap/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description =
> +      "Sophisticated chroot/build/flash tool to develop and install postmarketOS";
> +    homepage = "https://gitlab.com/postmarketOS/pmbootstrap";
> +    license = licenses.gpl3;

gpl3Plus : https://gitlab.com/postmarketOS/pmbootstrap/-/blob/master/pmbootstrap.py#L3
