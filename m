From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.coremltools: init at 4.1
Date: Fri, 11 Dec 2020 08:18:19 +0000
Message-ID: <105834.c743046568@nixpkgs.nixlore.dev>
In-Reply-To: <105834@nixpkgs.nixlore.dev>
References: <105834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105834#issuecomment-743046568
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 105834` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- python38Packages.coremltools

  2 packages built:

- python37Packages.coremltools
- python39Packages.coremltools
```
E                   Exception: Unable to load CoreML.framework. Cannot make prediction
```
I think CoreML is a darwin framework which is not available in nixpkgs, yet.
