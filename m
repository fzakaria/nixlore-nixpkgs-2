From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pyside2: 5.15.2 -> 5.15.5
Date: Tue, 21 Jun 2022 01:25:05 +0000
Message-ID: <178318.rc902084353@nixpkgs.nixlore.dev>
In-Reply-To: <178318.patch.d19e78af5faf@nixpkgs.nixlore.dev>
References: <178318@nixpkgs.nixlore.dev> <178318.patch.d19e78af5faf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178318#discussion_r902084353
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/onionshare/default.nix b/pkgs/applications/networking/onionshare/default.nix
> @@ -14,6 +14,7 @@
>  , pycrypto
>  , pynacl
>  , pyside2
> +, pysocks

Rename the commit as `onionshare-gui: add pysocks dependency`
