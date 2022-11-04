From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: 5.2.0 -> 5.3.2
Date: Fri, 04 Nov 2022 00:44:53 +0000
Message-ID: <198016.c1302828815@nixpkgs.nixlore.dev>
In-Reply-To: <198016@nixpkgs.nixlore.dev>
References: <198016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198016#issuecomment-1302828815
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR broke the build of jax, jaxlib (https://github.com/NixOS/nixpkgs/issues/199430), augmax and a bunch of others, likely including tensorflow. @dmivankov could you please revert this PR or follow-up with fixes for the now-broken packages?
