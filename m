From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.wasmer: make cargoHash invariant to the Python version
Date: Sat, 23 Jan 2021 13:47:20 +0000
Message-ID: <110580.c766077803@nixpkgs.nixlore.dev>
In-Reply-To: <110580@nixpkgs.nixlore.dev>
References: <110580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110580#issuecomment-766077803
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you elaborate what you mean? With this change, you can build `wasmer` with different Python versions without changing the hash.

When I put in a wrong hash and tried building it with python 3.7, 3.8 and 3.9 I would get a different hash each time even before I used the python version in the dep.s
