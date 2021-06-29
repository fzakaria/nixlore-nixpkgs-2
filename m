From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.faker: 6.6.3 -> 8.8.2
Date: Tue, 29 Jun 2021 19:32:56 +0000
Message-ID: <128645.c870859620@nixpkgs.nixlore.dev>
In-Reply-To: <128645@nixpkgs.nixlore.dev>
References: <128645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128645#issuecomment-870859620
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was just using master, because the python3 bump is a stdenv rebuild, and got tired waiting for my server to build openblas

That's why I suggested rebasing on the merge-base. You could build it on "master" but then merge into python-unstable.
