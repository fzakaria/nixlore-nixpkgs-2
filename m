From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-22.11] xdg-utils,nixos/xdg/portal: implement workaround for opening programs from FHS envs or wrappers reliably
Date: Sat, 21 Jan 2023 07:51:45 +0000
Message-ID: <210061.c1399202020@nixpkgs.nixlore.dev>
In-Reply-To: <210061@nixpkgs.nixlore.dev>
References: <210061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210061#issuecomment-1399202020
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we even be considering a backport with such a large rebuild?

I think the decision whether to backport is more about the (in)stability impact, not the rebuild amount. (Release branches already get mass rebuilds due to security updates.)
