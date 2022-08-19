From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.django_4: fix sandboxed test failure
Date: Fri, 19 Aug 2022 06:40:19 +0000
Message-ID: <187388.c1220309555@nixpkgs.nixlore.dev>
In-Reply-To: <187388@nixpkgs.nixlore.dev>
References: <187388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187388#issuecomment-1220309555
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for tackling this. Is it possible to (using `substituteInPlace`), replace that file path with the one from `tzdata` in nixpkgs? I do not know exactly how to do this, so I propose it just as an idea.
