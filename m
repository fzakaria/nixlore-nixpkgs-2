From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.simplisafe-python: 9.6.10 -> 10.0.0
Date: Sat, 29 May 2021 00:17:01 +0000
Message-ID: <121990.c850733166@nixpkgs.nixlore.dev>
In-Reply-To: <121990@nixpkgs.nixlore.dev>
References: <121990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121990#issuecomment-850733166
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `__darwinAllowLocalNetworking = true;` allows this to build on macos with the sandbox enabled.
