From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.graphviz: 0.16 -> 0.17
Date: Sun, 25 Jul 2021 17:14:41 +0000
Message-ID: <131426.c886232012@nixpkgs.nixlore.dev>
In-Reply-To: <131426@nixpkgs.nixlore.dev>
References: <131426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131426#issuecomment-886232012
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python3Packages.diagrams` tests were already failing but now it fails earlier:
```
ERROR: Could not find a version that satisfies the requirement graphviz<0.17.0,>=0.13.2 (from diagrams)
ERROR: No matching distribution found for graphviz<0.17.0,>=0.13.2
```Don't know how you want to handle that.
