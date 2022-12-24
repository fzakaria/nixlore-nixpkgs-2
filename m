From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.hydra: 1.1.1 -> 1.2.0, python310Packages.omegaconf: 2.1.1 -> 2.2.2
Date: Sat, 24 Dec 2022 00:51:02 +0000
Message-ID: <181328.c1364426316@nixpkgs.nixlore.dev>
In-Reply-To: <181328@nixpkgs.nixlore.dev>
References: <181328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181328#issuecomment-1364426316
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't support multiple versions of the same library with python3Packages, because they will conflict when used, even if transitively.

The variations introduced in https://github.com/NixOS/nixpkgs/pull/181328/commits/4b62b23cd003237b1906b5f9fbc933b8c652e9ad need to be reverted.

Applications can use overrides, libraries simply cannot.
