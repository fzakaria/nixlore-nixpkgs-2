From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sanic: skip tests on all archs
Date: Sat, 20 Nov 2021 02:35:40 +0000
Message-ID: <146706.c974579192@nixpkgs.nixlore.dev>
In-Reply-To: <146706@nixpkgs.nixlore.dev>
References: <146706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146706#issuecomment-974579192
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Failing for me too. I will just skip them...

Actually, it is working fine. The issue was the use of `nixpkgs-review` (that builds the package in parallel resulting in many failed tests because of this issue). However building one of them each time works fine.

Can you try @risicle?
