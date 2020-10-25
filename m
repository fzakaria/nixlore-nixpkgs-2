From: "greydot" <greydot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whalebird: init at 4.3.1
Date: Sun, 25 Oct 2020 21:31:15 +0000
Message-ID: <101689.rc511650908@nixpkgs.nixlore.dev>
In-Reply-To: <101689.rc511650495@nixpkgs.nixlore.dev>
References: <101689@nixpkgs.nixlore.dev> <101689.rc511650495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101689#discussion_r511650908
X-GitHub-Login: greydot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/whalebird/default.nix b/pkgs/applications/networking/whalebird/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +let
> +  pname = "whalebird";
> +  version = "4.2.3";
> +
> +  icon = fetchurl {
> +    url = "https://github.com/h3poteto/whalebird-desktop/blob/master/static/images/icon.png";
> +    sha256 = "1d95v1zl0iizfav5g7wp1m8dldi2p4dfg3nsr7nr43qcm2l44h5s";

Oh silly me! Fixed now.
