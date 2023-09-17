From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.manuf: init at 1.1.5
Date: Sun, 17 Sep 2023 14:36:46 +0000
Message-ID: <255080.rc1328101901@nixpkgs.nixlore.dev>
In-Reply-To: <255080.patch.9b49ad3bb898@nixpkgs.nixlore.dev>
References: <255080@nixpkgs.nixlore.dev> <255080.patch.9b49ad3bb898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255080#discussion_r1328101901
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/manuf/internal_db_update_nix.patch b/pkgs/development/python-modules/manuf/internal_db_update_nix.patch
> @@ -0,0 +1,51 @@
> [...]
> ++++ b/manuf/manuf.py
> +@@ -61,12 +61,19 @@ class MacParser(object):
> +         IOError: If manuf file could not be found.
> + 
> +     """
> +-    MANUF_URL = "https://gitlab.com/wireshark/wireshark/raw/master/manuf"
> ++    # https://github.com/coolbho3k/manuf/issues/34
> ++    MANUF_URL = "https://www.wireshark.org/download/automated/data/manuf"

Is this related to the db update?
If not, it would be easier to maintain if we split it into separate patches.
