From: "Minion3665" <Minion3665@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lavat: Init at 2.0.0
Date: Mon, 05 Jun 2023 21:46:55 +0000
Message-ID: <196393.rc1218628520@nixpkgs.nixlore.dev>
In-Reply-To: <196393.rc1218538927@nixpkgs.nixlore.dev>
References: <196393@nixpkgs.nixlore.dev> <196393.rc1218538927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196393#discussion_r1218628520
X-GitHub-Login: Minion3665
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/lavat/default.nix b/pkgs/tools/misc/lavat/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  pname = "lavat";
> +  inherit version;
> +
> +  src = fetchFromGitHub {
> +    owner = "AngelJumbo";
> +    repo = "lavat";
> +    rev = "v${version}";
> +    sha256 = "sha256-xDjqKhwoaqCqo7tkpcEe2MBEpVTJUOpKtu7Fi9aPOPo=";

possibly https://github.com/NixOS/nixpkgs/pull/112388? it was a while back but suggets the hash attribute is better than sha256

I probably won't change existing packages based on it but I'm fine with using `hash =` for new ones
