From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.coremltools: init at 4.1
Date: Fri, 04 Dec 2020 02:05:06 +0000
Message-ID: <105834.c738508382@nixpkgs.nixlore.dev>
In-Reply-To: <105834@nixpkgs.nixlore.dev>
References: <105834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105834#issuecomment-738508382
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 105834` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python37Packages.coremltools
- python39Packages.coremltools

  1 package built:

- python38Packages.coremltools

Python37 fails due to test failures related to pytorch and python39 fails because boto fails to build.

![image](https://user-images.githubusercontent.com/7258858/101112440-9348d300-35dd-11eb-9442-1a2e4bea3e07.png)
