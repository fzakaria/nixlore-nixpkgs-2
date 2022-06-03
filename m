From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.potentials: 0.3.3 -> 0.3.4
Date: Fri, 03 Jun 2022 16:17:47 +0000
Message-ID: <175941.r995166339@nixpkgs.nixlore.dev>
In-Reply-To: <175941@nixpkgs.nixlore.dev>
References: <175941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175941#pullrequestreview-995166339
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

downstream failure

```
       > Requirement already satisfied: cython in /nix/store/0mkpvna86xkxqimnz4icf1haz19miaan-python3.9-Cython-0.29.28/lib/python3.9/site-packages (from atomman==1.4.4) (0.29.28)
       > ERROR: Could not find a version that satisfies the requirement potentials==0.3.3 (from atomman) (from versions: none)
       > ERROR: No matching distribution found for potentials==0.3.3
       >
       For full logs, run 'nix log /nix/store/yvhg88zpnzyf54fcbvlxwdml9m3wng0s-python3.9-atomman-1.4.4.drv'.
       
https://github.com/NixOS/nixpkgs/pull/175941

1 package failed to build:
python39Packages.atomman

2 packages built:
python310Packages.potentials python39Packages.potentials
```
