From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update JAX
Date: Mon, 26 Jun 2023 08:47:07 +0000
Message-ID: <227145.c1606994271@nixpkgs.nixlore.dev>
In-Reply-To: <227145@nixpkgs.nixlore.dev>
References: <227145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227145#issuecomment-1606994271
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Is there a reason why python 3.11 support is disabled ?
> 
> @samuela @SomeoneSerge I checked `jax` 0.4.12 requirements and it only asks for python >= 3.8.

Are you OK if I go back to using the `torch-bin` approach for binary pre-fetching ?
Indeed, it would help with dealing with multiple python versions.
