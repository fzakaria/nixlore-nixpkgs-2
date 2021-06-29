From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.faker: 6.6.3 -> 8.8.2
Date: Tue, 29 Jun 2021 18:37:28 +0000
Message-ID: <128645.c870825433@nixpkgs.nixlore.dev>
In-Reply-To: <128645@nixpkgs.nixlore.dev>
References: <128645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128645#issuecomment-870825433
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But it would be better to also test whether those 500+ packages that depend on faker build with Python 3.9. Can you rebase on `git merge-base bump-faker python-unstable`?
