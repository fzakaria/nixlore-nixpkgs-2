From: "genofire" <genofire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubeswitch: 0.7.2 -> 0.8.0
Date: Mon, 21 Aug 2023 22:57:53 +0000
Message-ID: <247462.c1687171258@nixpkgs.nixlore.dev>
In-Reply-To: <247462@nixpkgs.nixlore.dev>
References: <247462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247462#issuecomment-1687171258
X-GitHub-Login: genofire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sadly, the behavior of kubeswitch has changed.

So `alias kubectx='export KUBECONFIG=$(switch)'` does not work anymore.
