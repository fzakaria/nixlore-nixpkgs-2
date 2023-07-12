From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3.pkgs.django-cacheops: update, fix build, refactor to run all tests
Date: Wed, 12 Jul 2023 17:38:58 +0000
Message-ID: <243108.c1632944742@nixpkgs.nixlore.dev>
In-Reply-To: <243108@nixpkgs.nixlore.dev>
References: <243108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243108#issuecomment-1632944742
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Somewhat unhappy with the packaging of before_after, but it seems like there's no better way to do (even if we would package unstable, we would need one of the patches).

Yes. before_after seems to be quite badly maintained. I kindly asked the maintainers to merge the PR and create a new release [here](https://github.com/c-oreills/before_after/pull/10)
