From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: unbreak selected packages
Date: Sun, 27 Nov 2022 20:46:42 +0000
Message-ID: <203327.c1328336366@nixpkgs.nixlore.dev>
In-Reply-To: <203327@nixpkgs.nixlore.dev>
References: <203327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203327#issuecomment-1328336366
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get quite a few build failures with this, e.g. bzlib
```
Setup: Encountered missing or private dependencies:
base >=4.3 && <4.16, bytestring >=0.9 && <0.11
```
