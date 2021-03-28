From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.labmath: init at 1.2.0
Date: Sun, 28 Mar 2021 13:28:37 +0000
Message-ID: <117882.c808897258@nixpkgs.nixlore.dev>
In-Reply-To: <117882@nixpkgs.nixlore.dev>
References: <117882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117882#issuecomment-808897258
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was surprised this kind of package appears to have no tests. Scary. Digging a bit it looks like a lot of the docstrings are written in a form possibly digestible by `doctests`, so as an improvement we could try running `doctests` over it.

But anyway, WFM linux x86_64.
