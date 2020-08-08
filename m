From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wg-bond: init at 0.2.0
Date: Sat, 08 Aug 2020 19:02:56 +0000
Message-ID: <94864.rc467494389@nixpkgs.nixlore.dev>
In-Reply-To: <94864.rc467485112@nixpkgs.nixlore.dev>
References: <94864@nixpkgs.nixlore.dev> <94864.rc467485112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94864#discussion_r467494389
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/wg-bond/default.nix b/pkgs/applications/networking/wg-bond/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +      lib.makeBinPath [ wireguard-tools ]
> +    }
> +  '';
> +
> +  meta = with lib; {
> +    description = "Wireguard configuration manager";
> +    homepage = "https://gitlab.com/cab404/wg-bond";
> +    license = licenses.gpl3;

>  I would also recommend switching to that as soon as possible,

I've added that to this milestone — thanks for the tip)
