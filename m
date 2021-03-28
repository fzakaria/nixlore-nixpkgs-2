From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pygments: enable tests
Date: Sun, 28 Mar 2021 19:16:55 +0000
Message-ID: <117886.r622774571@nixpkgs.nixlore.dev>
In-Reply-To: <117886@nixpkgs.nixlore.dev>
References: <117886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117886#pullrequestreview-622774571
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why don't we do this within `5.nix` and `default.nix`?
This trick only works because these two packages are not in pytest's `propagatedBuildInputs`. That they are not is only apparent from within the expression.
