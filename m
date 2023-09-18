From: "dani0854" <dani0854@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.manuf: init at 1.1.5
Date: Mon, 18 Sep 2023 08:21:01 +0000
Message-ID: <255080.rc1328387542@nixpkgs.nixlore.dev>
In-Reply-To: <255080.rc1328102223@nixpkgs.nixlore.dev>
References: <255080@nixpkgs.nixlore.dev> <255080.rc1328102223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255080#discussion_r1328387542
X-GitHub-Login: dani0854
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/manuf/internal_db_update_nix.patch b/pkgs/development/python-modules/manuf/internal_db_update_nix.patch
> @@ -0,0 +1,51 @@
> [...]
> ++++ b/manuf/test/test_manuf.py
> +@@ -8,7 +8,8 @@ class ManufTestCase(unittest.TestCase):
> + 
> +     def setUp(self):
> +         self.manuf = manuf.MacParser(manuf_name="manuf/test/manuf")
> +-    #
> ++
> ++    @unittest.skip("Won't work on nix, requires internet access")

Done
