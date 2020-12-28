From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] linphone: 4.2.4 -> 4.2.5 and update all major SIP-related dependencies
Date: Mon, 28 Dec 2020 14:38:38 +0000
Message-ID: <107799.rc549370393@nixpkgs.nixlore.dev>
In-Reply-To: <107799.patch.ccb88fd16240@nixpkgs.nixlore.dev>
References: <107799@nixpkgs.nixlore.dev> <107799.patch.ccb88fd16240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107799#discussion_r549370393
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/bzrtp/default.nix b/pkgs/development/libraries/bzrtp/default.nix
> @@ -7,7 +7,7 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "bzrtp";
> -  version = "4.4.0";
> +  version = "4.4.9";

I think your forgot to change the hash here.
