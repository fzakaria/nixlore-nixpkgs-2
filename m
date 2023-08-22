From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Struggling with packaging a Bazel project
Date: Tue, 22 Aug 2023 11:18:35 +0000
Message-ID: <250705.c1687992353@nixpkgs.nixlore.dev>
In-Reply-To: <250705@nixpkgs.nixlore.dev>
References: <250705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250705#issuecomment-1687992353
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Solved by adding `dontAddBazelOpts = true`.
