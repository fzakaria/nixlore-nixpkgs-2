From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [22.05] Revert "python3Packages.mistune_0_8: mark knownVulnerabilities CVE-2022-34749"
Date: Tue, 23 Aug 2022 13:54:02 +0000
Message-ID: <188031.c1224111009@nixpkgs.nixlore.dev>
In-Reply-To: <188031@nixpkgs.nixlore.dev>
References: <188031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188031#issuecomment-1224111009
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should probably also fix on master
```
pkgs/top-level/python-aliases.nix:  mistune_0_8 = throw "mistune_0_8 was removed because it was outdated and insecure"; # added 2022-08-12
```
