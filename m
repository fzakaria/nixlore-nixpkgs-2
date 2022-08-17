From: "gilacost" <gilacost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yabai: 3.3.10 -> 4.0.1
Date: Wed, 17 Aug 2022 12:55:23 +0000
Message-ID: <186108.c1217972975@nixpkgs.nixlore.dev>
In-Reply-To: <186108@nixpkgs.nixlore.dev>
References: <186108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186108#issuecomment-1217972975
X-GitHub-Login: gilacost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am closing this until macOS 12 SDK is ready. @SuperSandro2000 you should be able to build locally if you have latest command line tools installed via xcode prompt.  [This should do.](https://github.com/NixOS/nixpkgs/pull/186108/commits/ed1d48dda1524b807fe4b861dc3c18c295ba32b9#diff-616af18b6dce7b4877c13a0b54d446d4efea77eb1f2a79371bf5a882b33a578bR13-R17).
And then build it with:
```bash
nix-env -iA yabai -f ./
```
