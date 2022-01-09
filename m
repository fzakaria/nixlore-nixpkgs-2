From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yash: init at 2.52
Date: Sun, 09 Jan 2022 00:40:23 +0000
Message-ID: <154045.rc780721109@nixpkgs.nixlore.dev>
In-Reply-To: <154045.patch.71930ab2f4cd@nixpkgs.nixlore.dev>
References: <154045@nixpkgs.nixlore.dev> <154045.patch.71930ab2f4cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154045#discussion_r780721109
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/yash/default.nix b/pkgs/shells/yash/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  version = "2.52";
> +
> +  src = fetchurl {
> +    url = "https://osdn.net/dl/yash/yash-${version}.tar.xz";
> +    sha256 = "sha256:1jdmj4cyzwxxyyqf20y1zi578h7md860ryffp02qi143zpppn4sm";
> +  };
> +
> +  meta = with lib; {

`meta` should be the next-to-latest attribute of an expression.
