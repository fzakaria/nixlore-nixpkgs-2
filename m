From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] heisenbridge: 1.7.0 -> 1.7.1
Date: Mon, 22 Nov 2021 21:54:02 +0000
Message-ID: <147024.c975951758@nixpkgs.nixlore.dev>
In-Reply-To: <147024@nixpkgs.nixlore.dev>
References: <147024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147024#issuecomment-975951758
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
  adding 'heisenbridge-1.7.1.dist-info/RECORD'
  removing build/bdist.linux-x86_64/wheel
  Finished executing setuptoolsBuildPhase
  installing
  Executing pipInstallPhase
  /build/source/dist /build/source
  Processing ./heisenbridge-1.7.1-py3-none-any.whl
  Requirement already satisfied: mautrix<0.12,>=0.10.5 in /nix/store/s8j9i5z0z876ppgg38l64v6rzra1prir-python3.9-mautrix-0.11.3/lib/python3.9/site-packages (from heisenbridge==1.7.1) (0.11.3)
  ERROR: Could not find a version that satisfies the requirement aiohttp<3.8,>=3.6 (from heisenbridge) (from versions: none)
  ERROR: No matching distribution found for aiohttp<3.8,>=3.6
cannot build derivation '/nix/store/sv1bq8d4c6jnjymmkd6261cvcn5z824x-review-shell.drv': 1 dependencies couldn't be built
```
Seems like it doesn't like the aiohttp version we have now
