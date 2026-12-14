From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick: 7.1.2-37 -> 7.1.2-38
Date: Mon, 14 Dec 2026 00:26:04 +0000
Message-ID: <602023.c7683549060@nixpkgs.nixlore.dev>
In-Reply-To: <602023@nixpkgs.nixlore.dev>
References: <602023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602023#issuecomment-7683549060
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 602023 --package imagemagickBig --package imagemagick_light --package imagemagick --package imagemagick.tests`
Commit: `13e0ef2a91059b9b270451676eaee44d5512cdeb`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- imagemagick.tests.willow

  ✅ 4 tests built:

- imagemagick.tests.ImageMagick
- imagemagick.tests.pkg-config
- imagemagick.tests.nixos-icons
- imagemagick.tests.img2pdf

  ✅ 3 packages built:

- imagemagick
- imagemagick_light
- imagemagickBig

---

imagemagick.tests.willow
<pre>Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
unpacking source archive /nix/store/g2l8qzvk88pa45j6ikdzfsigdjnd3ap4-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/willow/utils/deprecation.py&quot;
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...

ERROR Unmet dependencies (checked against /nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/bin/python3.14):
        flit_core&lt;4,&gt;=3.2
                wanted: &lt;4,&gt;=3.2
                found: 4.2.0</pre>
