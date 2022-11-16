From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] asterisk: 16.26.1 -> 16.29.0, 18.12.1 -> 18.15.0, 19.4.1 -> 19.7.0, init 20.0.0
Date: Wed, 16 Nov 2022 10:34:51 +0000
Message-ID: <201323.rc1023817289@nixpkgs.nixlore.dev>
In-Reply-To: <201323.rc1023345039@nixpkgs.nixlore.dev>
References: <201323@nixpkgs.nixlore.dev> <201323.rc1023345039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201323#discussion_r1023817289
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/asterisk/default.nix b/pkgs/servers/asterisk/default.nix
> @@ -117,6 +122,7 @@ let
>      inherit version sha256;
>      externals = {
>        "externals_cache/pjproject-2.12.tar.bz2" = pjproject_2_12;
> +      "externals_cache/pjproject-2.12.1.tar.bz2" = pjproject_2_12_1;

I've removed pjsip 2.12, and added patches to fix the 2.12.1 CVE's. It's harder to substitute because the asterisk build checks the hash.
