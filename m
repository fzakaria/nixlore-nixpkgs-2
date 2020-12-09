From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: 1.14.0 -> 1.14.1
Date: Wed, 09 Dec 2020 09:17:00 +0000
Message-ID: <106001.c741642351@nixpkgs.nixlore.dev>
In-Reply-To: <106001@nixpkgs.nixlore.dev>
References: <106001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106001#issuecomment-741642351
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build fails:
```sh
ERROR: Could not find a version that satisfies the requirement filelock>=3.0.8 (from tldextract)
ERROR: No matching distribution found for filelock>=3.0.8
builder for '/nix/store/60ps1ykykrbca2ppac2b74fyq8g7qynl-python3.8-tldextract-3.1.0.drv' failed with exit code 1
cannot build derivation '/nix/store/9fhh15ngvr00snbhigk21k0ri2cg33bc-qutebrowser-1.14.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/9fhh15ngvr00snbhigk21k0ri2cg33bc-qutebrowser-1.14.1.drv' failed
```
Fix #106420.
