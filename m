From: "nbren12" <nbren12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python37Packages.tensorflow-bin_2: fix tensorflow-bin_2 on mac
Date: Thu, 18 Mar 2021 07:29:05 +0000
Message-ID: <116496.c801697443@nixpkgs.nixlore.dev>
In-Reply-To: <116496@nixpkgs.nixlore.dev>
References: <116496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116496#issuecomment-801697443
X-GitHub-Login: nbren12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed the remaining version conflict issues and the ignored the failing network related tests in the upstream packages.

These upstream packages mostly had some mocked local webserver tests. It is interesting that these were building on Linux, but not Mac. Does the linux sandboxing somehow allow for local network based tests?
