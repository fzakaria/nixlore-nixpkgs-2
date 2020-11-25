From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana: 7.3.3 -> 7.3.4
Date: Wed, 25 Nov 2020 10:02:36 +0000
Message-ID: <104794.c733603934@nixpkgs.nixlore.dev>
In-Reply-To: <104794@nixpkgs.nixlore.dev>
References: <104794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104794#issuecomment-733603934
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I diffed the tarball contents :upside_down_face:
"-ger" is with the hash ending in ...hwk
"-fin" in ...rgv

```diff
Binary files grafana-7.3.4-ger/bin/grafana-cli and grafana-7.3.4-fin/bin/grafana-cli differ
diff -u '--color=always' -u --color -r grafana-7.3.4-ger/bin/grafana-cli.md5 grafana-7.3.4-fin/bin/grafana-cli.md5
--- grafana-7.3.4-ger/bin/grafana-cli.md5	2020-11-24 13:26:53.000000000 +0100
+++ grafana-7.3.4-fin/bin/grafana-cli.md5	2020-11-24 15:31:01.000000000 +0100
@@ -1 +1 @@
-0e8949cbb19ae99265846e4d1fc1b0cc
+07da47b961b5d07ff4bdf012c600dde9
Binary files grafana-7.3.4-ger/bin/grafana-server and grafana-7.3.4-fin/bin/grafana-server differ
diff -u '--color=always' -u --color -r grafana-7.3.4-ger/bin/grafana-server.md5 grafana-7.3.4-fin/bin/grafana-server.md5
--- grafana-7.3.4-ger/bin/grafana-server.md5	2020-11-24 13:26:53.000000000 +0100
+++ grafana-7.3.4-fin/bin/grafana-server.md5	2020-11-24 15:31:01.000000000 +0100
@@ -1 +1 @@
-ae712e79b5544ec3de6103f0feb63c64
+038659c3a97473575e79fdadde9ee15e
diff -u '--color=always' -u --color -r grafana-7.3.4-ger/plugins-bundled/gel-0.6.0/MANIFEST.txt grafana-7.3.4-fin/plugins-bundled/gel-0.6.0/MANIFEST.txt
--- grafana-7.3.4-ger/plugins-bundled/gel-0.6.0/MANIFEST.txt	2020-11-24 13:26:54.000000000 +0100
+++ grafana-7.3.4-fin/plugins-bundled/gel-0.6.0/MANIFEST.txt	2020-11-24 15:31:01.000000000 +0100
@@ -9,7 +9,7 @@
   "signedByOrgName": "Grafana Labs",
   "plugin": "gel",
   "version": "0.6.0",
-  "time": 1606220813528,
+  "time": 1606228261061,
   "keyId": "7e4d0c6a708866e7",
   "files": {
     "README.md": "84ddf7143f83dec00d70cb19f64df9dd34ddbadedf05b8c243ef0f512ca46de5",
@@ -23,9 +23,9 @@
 Version: OpenPGP.js v4.10.1
 Comment: https://openpgpjs.org
 
-wqAEARMKAAYFAl+8/A0ACgkQfk0ManCIZucJ2gIGLCdaXsXDCHTBTyBxHZ4i
-amUpd9A06WNlJIfuZGECr76Bh4SEJDK4mHOc6zNtbBj+Qx45i/1F42RbkjAY
-Wh/hW6ECCOJVvc1nX6l07Vrt5Az5TjvXIvKB1ePi2uNvW4yVhpMFrNkKvf3u
-CO8eJGoWEwJ9ZIrZBfnCn+xr6n7ymGX1yOhf
-=C1Vw
+wqEEARMKAAYFAl+9GSUACgkQfk0ManCIZueJPQIJASLx+jt8IbjSCCQn6Cdl
+NBvK+pCPgl72H+HDjcIAypENm7MNB4cLB9MCzO5zXbP7jTTlOiB9Mahgsnag
+d2LcehB1AgiVXYWTFW1GXGemCcKa6IcPK9Nj7po4QWMsmEhRYPzgii6LDkFK
+xI8OxwGF7ue8zVLfIg431XF9sL5ckiNz0LJPKg==
+=fS0K
 -----END PGP SIGNATURE-----
diff -u '--color=always' -u --color -r grafana-7.3.4-ger/plugins-bundled/internal/input-datasource/MANIFEST.txt grafana-7.3.4-fin/plugins-bundled/internal/input-datasource/MANIFEST.txt
--- grafana-7.3.4-ger/plugins-bundled/internal/input-datasource/MANIFEST.txt	2020-11-24 13:26:54.000000000 +0100
+++ grafana-7.3.4-fin/plugins-bundled/internal/input-datasource/MANIFEST.txt	2020-11-24 15:31:01.000000000 +0100
@@ -9,7 +9,7 @@
   "signedByOrgName": "Grafana Labs",
   "plugin": "input",
   "version": "1.0.0",
-  "time": 1606220358744,
+  "time": 1606227787023,
   "keyId": "7e4d0c6a708866e7",
   "files": {
     "LICENSE": "cfc7749b96f63bd31c3c42b5c471bf756814053e847c10f3eb003417bc523d30",
@@ -25,9 +25,9 @@
 Version: OpenPGP.js v4.10.1
 Comment: https://openpgpjs.org
 
-wqAEARMKAAYFAl+8+kYACgkQfk0ManCIZufZCQIHZD2ma6mUfEm8tEZnyu/H
-lc1p+2mhO8TtXQVTr0RO+usccNBjagE10D/Ju0lVc1cp4lCbejilHUYXygsH
-GqJwdcsCB3haRkb8W4azHdCdv/qjysmwDhyJMxGAgJpxZARBeTZSMsaUaG6X
-8pYYhNHee66QRXYUO++HCiGaLYKHNAihLszK
-=QfaJ
+wqAEARMKAAYFAl+9F0sACgkQfk0ManCIZueqfQIIi+EC0/NUx4pMu2qQu9O0
+u0dm42DBDHrIfl8uUZXS3o4g/MHCOTj25yb87Duqkpl2KD3tG04Kul75HKoE
+GGrT2fECCNgM2Ketw9H/BSeoNvri7utlOX9n2u1Y+HNG3EQH9N0wpi6HCpJA
+5QEcrVMcMGVVgm7ogaK2BorwySi1n39xaYdz
+=kvlm
 -----END PGP SIGNATURE-----
diff -u '--color=always' -u --color -r grafana-7.3.4-ger/scripts/lib.star grafana-7.3.4-fin/scripts/lib.star
--- grafana-7.3.4-ger/scripts/lib.star	2020-11-24 13:26:53.000000000 +0100
+++ grafana-7.3.4-fin/scripts/lib.star	2020-11-24 15:31:01.000000000 +0100
@@ -301,6 +301,7 @@
         'image': publish_image,
         'depends_on': [
             'build-storybook',
+            'end-to-end-tests',
         ],
         'environment': {
             'GCP_KEY': {
diff -u '--color=always' -u --color -r grafana-7.3.4-ger/scripts/release.star grafana-7.3.4-fin/scripts/release.star
--- grafana-7.3.4-ger/scripts/release.star	2020-11-24 13:26:53.000000000 +0100
+++ grafana-7.3.4-fin/scripts/release.star	2020-11-24 15:31:01.000000000 +0100
@@ -45,7 +45,8 @@
         'name': 'release-npm-packages',
         'image': build_image,
         'depends_on': [
-            'end-to-end-tests',
+            # Has to run after publish-storybook since this step cleans the files publish-storybook depends on
+            'publish-storybook',
         ],
         'environment': {
             'NPM_TOKEN': {
@@ -78,8 +79,8 @@
     if publish:
         steps.extend([
             upload_packages_step(edition=edition, ver_mode=ver_mode),
-            release_npm_packages_step(edition=edition, ver_mode=ver_mode),
             publish_storybook_step(edition=edition, ver_mode=ver_mode),
+            release_npm_packages_step(edition=edition, ver_mode=ver_mode),
         ])
     windows_steps = get_windows_steps(edition=edition, ver_mode=ver_mode)
 

```
