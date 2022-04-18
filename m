From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Provide NSS modules globally, make nscd unnecessary (v2)
Date: Mon, 18 Apr 2022 02:43:21 +0000
Message-ID: <155655.c1101038995@nixpkgs.nixlore.dev>
In-Reply-To: <155655@nixpkgs.nixlore.dev>
References: <155655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155655#issuecomment-1101038995
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I said on that PR, I am less enamored with the idea of `unscd` in particular, than the principle that the choice of daemon should be configurable in NixOS, rather than hardcoded conditional code. I am happy to add the `unscd` package too in case anyone wants to try it out, even if I am not optomistic that package in particular would save the day.

The best solution does seem to team up with Guix to ensure that the upstream NSCD becomes a lot simpler.
