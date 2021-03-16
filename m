From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heimdal: python2 -> python3
Date: Tue, 16 Mar 2021 19:17:41 +0000
Message-ID: <116543.c800537312@nixpkgs.nixlore.dev>
In-Reply-To: <116543@nixpkgs.nixlore.dev>
References: <116543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116543#issuecomment-800537312
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116543` at 08d0cc05 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages skipped due to time constraints:

- citrix_workspace (citrix_workspace_21_01_0)
- citrix_workspace_20_04_0
- citrix_workspace_20_06_0
- citrix_workspace_20_09_0
- citrix_workspace_20_10_0
- citrix_workspace_20_12_0

  1 package built successfully:

- heimdal <https://gist.github.com/8a275d394d29b0231a92a86f53f46526> (libheimdal)

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/kerberos/heimdal.nix:91:3:
```
   |
91 |   meta = {
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/libraries/kerberos/heimdal.nix:21:15:
```
   |
21 |   patches = [ ./heimdal-make-missing-headers.patch ];
   |               ^
```
----------------

Result of `nixpkgs-review pr 116543` at 08d0cc05 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages skipped due to time constraints:

- citrix_workspace (citrix_workspace_21_01_0)
- citrix_workspace_20_04_0
- citrix_workspace_20_06_0
- citrix_workspace_20_09_0
- citrix_workspace_20_10_0
- citrix_workspace_20_12_0
- firefox-beta-bin-unwrapped
- firefox-devedition-bin-unwrapped

  5 packages built successfully:

- dropbox
- dropbox-cli <https://gist.github.com/945e05f343df67c61bd58f728a041362>
- firefox-bin-unwrapped <https://gist.github.com/04b87192136c0fd3776ac53aaaba0d06>
- heimdal <https://gist.github.com/d1a02a7c2ec2bbd5b1de47c96ed321df> (libheimdal)
- mate.caja-dropbox <https://gist.github.com/fc03c2af7ae47945bd080b8731953648>

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/kerberos/heimdal.nix:91:3:
```
   |
91 |   meta = {
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/libraries/kerberos/heimdal.nix:21:15:
```
   |
21 |   patches = [ ./heimdal-make-missing-headers.patch ];
   |               ^
```
