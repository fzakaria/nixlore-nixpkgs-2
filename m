From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.pyahocorasick: 1.4.0 -> 1.4.1
Date: Wed, 30 Jun 2021 19:13:28 +0000
Message-ID: <128741.r696529825@nixpkgs.nixlore.dev>
In-Reply-To: <128741@nixpkgs.nixlore.dev>
References: <128741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128741#pullrequestreview-696529825
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/128741

2 packages failed to build:
python38Packages.tern python39Packages.tern

33 packages built:
detect-secrets python38Packages.angr python38Packages.angrop python38Packages.cle python38Packages.debian-inspector python38Packages.extractcode python38Packages.extractcode-7z python38Packages.extractcode-libarchive python38Packages.karton-autoit-ripper python38Packages.karton-config-extractor python38Packages.malduck python38Packages.pefile python38Packages.pyahocorasick python38Packages.pyimpfuzzy python38Packages.qiling python38Packages.scancode-toolkit python39Packages.angr python39Packages.angrop python39Packages.cle python39Packages.debian-inspector python39Packages.extractcode python39Packages.extractcode-7z python39Packages.extractcode-libarchive python39Packages.karton-autoit-ripper python39Packages.karton-config-extractor python39Packages.malduck python39Packages.pefile python39Packages.pyahocorasick python39Packages.pyimpfuzzy python39Packages.qiling python39Packages.scancode-toolkit xorex yarGen
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
