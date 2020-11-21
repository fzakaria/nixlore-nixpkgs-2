From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Evaluation error on master related to Cachix
Date: Sat, 21 Nov 2020 09:08:03 +0000
Message-ID: <104475.c731551833@nixpkgs.nixlore.dev>
In-Reply-To: <104475@nixpkgs.nixlore.dev>
References: <104475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104475#issuecomment-731551833
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably because it now has
```
 hydraPlatforms = stdenv.lib.platforms.none;
```
