From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.mypy: 0.812 -> 0.910
Date: Sun, 18 Jul 2021 20:35:07 +0000
Message-ID: <130173.c882113434@nixpkgs.nixlore.dev>
In-Reply-To: <130173@nixpkgs.nixlore.dev>
References: <130173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130173#issuecomment-882113434
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks to @bjornfor's reference, I can confirm that disabling `mypyc` results in a successful build. Given the (huge) runtime impact, it's not really an option though.
