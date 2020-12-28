From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] linphone: 4.2.4 -> 4.2.5 and update all major SIP-related dependencies
Date: Mon, 28 Dec 2020 14:43:32 +0000
Message-ID: <107799.rc549371960@nixpkgs.nixlore.dev>
In-Reply-To: <107799.rc549370393@nixpkgs.nixlore.dev>
References: <107799@nixpkgs.nixlore.dev> <107799.rc549370393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107799#discussion_r549371960
X-GitHub-Login: schmittlauch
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

Don't ask me why, but `1yjmsbqmymzl4r7sba6w4a2yld8m6hzafr6jf7sj0syhwpnc3zv6` is indeed the correct hash for bzrtp-4.4.9, I tried changing it but that is what got fetched.
