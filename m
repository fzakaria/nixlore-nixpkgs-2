From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.torch-bin: misleading license
Date: Mon, 08 May 2023 22:39:02 +0000
Message-ID: <222468.c1539153801@nixpkgs.nixlore.dev>
In-Reply-To: <222468@nixpkgs.nixlore.dev>
References: <222468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222468#issuecomment-1539153801
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since https://github.com/NixOS/nixpkgs/pull/227420:

```console
❯ nix eval github:nixos/nixpkgs/master#python3Packages.torch-bin.meta.license --json | jq
[
  {
    "deprecated": false,
    "free": true,
    "fullName": "BSD 3-clause \"New\" or \"Revised\" License",
    "redistributable": true,
    "shortName": "bsd3",
    "spdxId": "BSD-3-Clause",
    "url": "https://spdx.org/licenses/BSD-3-Clause.html"
  },
  {
    "deprecated": false,
    "free": false,
    "fullName": "Intel Simplified Software License",
    "redistributable": false,
    "shortName": "issl",
    "url": "https://software.intel.com/en-us/license/intel-simplified-software-license"
  },
  {
    "deprecated": false,
    "free": false,
    "fullName": "Unfree redistributable",
    "redistributable": true,
    "shortName": "unfreeRedistributable"
  }
]
```
