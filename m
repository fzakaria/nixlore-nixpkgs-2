From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.graphviz: 0.16 -> 0.17
Date: Sun, 25 Jul 2021 22:38:24 +0000
Message-ID: <131426.c886267527@nixpkgs.nixlore.dev>
In-Reply-To: <131426@nixpkgs.nixlore.dev>
References: <131426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131426#issuecomment-886267527
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `python3Packages.diagrams` tests were already failing but now it fails earlier:
>
> ```
> ERROR: Could not find a version that satisfies the requirement graphviz<0.17.0,>=0.13.2 (from diagrams)
> ERROR: No matching distribution found for graphviz<0.17.0,>=0.13.2
> ```
>
> Don't know how you want to handle that.

It can probably be fixed with https://github.com/mingrammer/diagrams/pull/561 but since the package only breaks in a different way I am going to merge it anyway.
