From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.cnvkit: Change to use pytest and build on current master
Date: Fri, 19 May 2023 09:28:16 +0000
Message-ID: <231118.c1554295823@nixpkgs.nixlore.dev>
In-Reply-To: <231118@nixpkgs.nixlore.dev>
References: <231118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231118#issuecomment-1554295823
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 231118` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python310Packages.cnvkit
- python310Packages.cnvkit.dist

  4 packages built:

- python310Packages.apricot-select
- python310Packages.apricot-select.dist
- python310Packages.pomegranate
- python310Packages.pomegranate.dist
```
cnvkit> INFO: pip is looking at multiple versions of cnvkit to determine which version is compatible with other requirements. This could take a while.
cnvkit> ERROR: Could not find a version that satisfies the requirement nose (from apricot-select) (from versions: none)
cnvkit> ERROR: No matching distribution found for nose
cnvkit> 
````
