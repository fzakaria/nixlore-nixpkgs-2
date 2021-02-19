From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud-client: 3.0.3 -> 3.1.3
Date: Fri, 19 Feb 2021 23:20:00 +0000
Message-ID: <113731.c782443678@nixpkgs.nixlore.dev>
In-Reply-To: <113731@nixpkgs.nixlore.dev>
References: <113731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113731#issuecomment-782443678
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113731` at b05de21d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- nextcloud-client <https://gist.github.com/b7e80dcd3d42b0fc81cc324f548513eb>

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/networking/nextcloud-client/default.nix:33:5:
```
   |
33 |     ./0001-Explicitly-copy-dbus-files-into-the-store-dir.patch
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/networking/nextcloud-client/default.nix:69:5:
```
   |
69 |     license = licenses.gpl2;
   |     ^
```
--------

Result of `nixpkgs-review pr 113731` at b05de21d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- nextcloud-client <https://gist.github.com/4027fad53c14a64266d96503440fdc2f>

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/networking/nextcloud-client/default.nix:33:5:
```
   |
33 |     ./0001-Explicitly-copy-dbus-files-into-the-store-dir.patch
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/networking/nextcloud-client/default.nix:69:5:
```
   |
69 |     license = licenses.gpl2;
   |     ^
```
