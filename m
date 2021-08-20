From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: palemoon: possible improvement
Date: Fri, 20 Aug 2021 14:19:18 +0000
Message-ID: <117369.c902726479@nixpkgs.nixlore.dev>
In-Reply-To: <117369@nixpkgs.nixlore.dev>
References: <117369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117369#issuecomment-902726479
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should prolly also add `requiredSystemFeatures = [ "big-parallel" ];` to the derivation. Takes >2½h on Hydra with just 2 cores:
```
150:37.24(B We know it took a while, but your build finally finished successfully!
```
