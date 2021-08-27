From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.poetry: 1.1.7 -> 1.1.8
Date: Fri, 27 Aug 2021 01:54:33 +0000
Message-ID: <135502.c906864795@nixpkgs.nixlore.dev>
In-Reply-To: <135502@nixpkgs.nixlore.dev>
References: <135502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135502#issuecomment-906864795
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got the failures by running nixpkgs-review and limiting the amount of rebuild packages.

But since we are doing a python-unstable run right now which includes a bump for pylint I would suggest you wait a little because we probably cherry-pick the changes that are missing in python-unstable.
