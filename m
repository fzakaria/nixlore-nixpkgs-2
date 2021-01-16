From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.check-manifest,pythonPackages.swaglyrics: Fix dependencies; botan: fix compilation on darwin
Date: Sat, 16 Jan 2021 16:17:12 +0000
Message-ID: <109539.c761589937@nixpkgs.nixlore.dev>
In-Reply-To: <109539@nixpkgs.nixlore.dev>
References: <109539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109539#issuecomment-761589937
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1 nix-build -A swaglyrics
...
adding 'SwSpotify/__main__.py'
adding 'SwSpotify/spotify.py'
adding 'SwSpotify/web_server.py'
adding 'SwSpotify-1.2.1.dist-info/LICENSE'
adding 'SwSpotify-1.2.1.dist-info/METADATA'
adding 'SwSpotify-1.2.1.dist-info/WHEEL'
adding 'SwSpotify-1.2.1.dist-info/top_level.txt'
adding 'SwSpotify-1.2.1.dist-info/RECORD'
removing build/bdist.macosx-10.6-x86_64/wheel
Finished executing setuptoolsBuildPhase
installing
Executing pipInstallPhase
/private/tmp/nix-build-python3.8-SwSpotify-1.2.1.drv-0/source/dist /private/tmp/nix-build-python3.8-SwSpotify-1.2.1.drv-0/source
Processing ./SwSpotify-1.2.1-py3-none-any.whl
ERROR: Could not find a version that satisfies the requirement pyobjc; platform_system == "Darwin" (from swspotify)
ERROR: No matching distribution found for pyobjc; platform_system == "Darwin"
builder for '/nix/store/xm1li0fk77mbs20p1ka1h9145fixkxbk-python3.8-SwSpotify-1.2.1.drv' failed with exit code 1
cannot build derivation '/nix/store/jfvq63bkzchb43gc1bkga201c85xh6nz-swaglyrics-1.2.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/jfvq63bkzchb43gc1bkga201c85xh6nz-swaglyrics-1.2.2.drv' failed
```
