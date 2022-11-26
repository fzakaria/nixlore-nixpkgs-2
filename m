From: "elohmeier" <elohmeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkpasswd: enable on darwin
Date: Sat, 26 Nov 2022 14:39:54 +0000
Message-ID: <202364.rc1032796063@nixpkgs.nixlore.dev>
In-Reply-To: <202364.rc1031144466@nixpkgs.nixlore.dev>
References: <202364@nixpkgs.nixlore.dev> <202364.rc1031144466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202364#discussion_r1032796063
X-GitHub-Login: elohmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/mkpasswd/default.nix b/pkgs/tools/security/mkpasswd/default.nix
> @@ -16,6 +16,5 @@ stdenv.mkDerivation {
>      description = "Overfeatured front-end to crypt, from the Debian whois package";
>      license = licenses.gpl2;
>      maintainers = with maintainers; [ cstrahan fpletz ];
> -    platforms = platforms.linux;

Thanks, fixed.
