From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Udisks 2.10.0
Date: Thu, 29 Jun 2023 10:34:18 +0000
Message-ID: <240403.rc1246446329@nixpkgs.nixlore.dev>
In-Reply-To: <240403.rc1245780913@nixpkgs.nixlore.dev>
References: <240403@nixpkgs.nixlore.dev> <240403.rc1245780913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240403#discussion_r1246446329
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/udisks/fix-paths.patch b/pkgs/os-specific/linux/udisks/fix-paths.patch
> @@ -8,109 +8,20 @@ index ca802cce..bfd1c29e 100644
> [...]
> ---- a/src/tests/integration-test
> -+++ b/src/tests/integration-test
> -@@ -299,7 +299,7 @@ class UDisksTestCase(unittest.TestCase):
> -         if not device:
> -             device = cls.devname(partition)
> -         result = {}
> --        cmd = subprocess.Popen(['blkid', '-p', '-o', 'udev', device], stdout=subprocess.PIPE)
> -+        cmd = subprocess.Popen(['@blkid@', '-p', '-o', 'udev', device], stdout=subprocess.PIPE)

Done.
