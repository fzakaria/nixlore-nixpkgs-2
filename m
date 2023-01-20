From: "prsteele" <prsteele@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages: mark some broken packages as not broken
Date: Fri, 20 Jan 2023 00:44:59 +0000
Message-ID: <211517.c1397791105@nixpkgs.nixlore.dev>
In-Reply-To: <211517@nixpkgs.nixlore.dev>
References: <211517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211517#issuecomment-1397791105
X-GitHub-Login: prsteele
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do have the question of "is this the right approach?" If the `broken.yaml` file is made from scratch each time the Hackage package set is regenerated, then I suspect this PR is unnecessary.
