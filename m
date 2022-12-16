From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shadow: add tcb support
Date: Fri, 16 Dec 2022 01:02:39 +0000
Message-ID: <204836.rc1050277058@nixpkgs.nixlore.dev>
In-Reply-To: <204836.patch.05046655d84f@nixpkgs.nixlore.dev>
References: <204836@nixpkgs.nixlore.dev> <204836.patch.05046655d84f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204836#discussion_r1050277058
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/shadow/default.nix b/pkgs/os-specific/linux/shadow/default.nix
> @@ -1,6 +1,6 @@
>  { lib, stdenv, nixosTests, fetchpatch, fetchFromGitHub, autoreconfHook, libxslt
>  , libxml2 , docbook_xml_dtd_45, docbook_xsl, itstool, flex, bison, runtimeShell
> -, libxcrypt, pam ? null, glibcCross ? null
> +, libxcrypt, pam ? null, tcb ? null, glibcCross ? null

Please use a boolean like input variable instead of overwriting packages to null.
