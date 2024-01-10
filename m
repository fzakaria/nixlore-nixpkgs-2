From: "jhvst" <jhvst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] opengl: use requiredKernelConfig
Date: Wed, 10 Jan 2024 15:53:10 +0000
Message-ID: <187588.c1885123250@nixpkgs.nixlore.dev>
In-Reply-To: <187588@nixpkgs.nixlore.dev>
References: <187588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187588#issuecomment-1885123250
X-GitHub-Login: jhvst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have moved on to use different kind of kernel configuration, i.e., the one in which I supply `kernelPatches`: https://github.com/jhvst/nix-config/blob/0bbeb07fff704f711abfea15dd49288242bc76fc/hosts/muro/default.nix#L64

Reason for this is that manual kernel configuration caused more regression that they did good.

For this reason, this PR is hugely stale now, for which I am closing this issue.
