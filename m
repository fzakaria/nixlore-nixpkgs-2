From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.aiodiscover: 1.3.3 -> 1.3.4
Date: Tue, 13 Apr 2021 20:24:28 +0000
Message-ID: <119294.c819028854@nixpkgs.nixlore.dev>
In-Reply-To: <119294@nixpkgs.nixlore.dev>
References: <119294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119294#issuecomment-819028854
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we get an imports check on aiodiscover?

I guess that we could run some of the tests (those which do not require access to `/etc/resolv.conf`) and use `pythonImportsCheck`.
