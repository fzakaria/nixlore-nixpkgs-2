From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] agdaPackages: Don't build broken packages on hydra
Date: Thu, 22 Jul 2021 15:21:27 +0000
Message-ID: <131089.c884999892@nixpkgs.nixlore.dev>
In-Reply-To: <131089@nixpkgs.nixlore.dev>
References: <131089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131089#issuecomment-884999892
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Okay with me if it is intentional that setting broken will overwrite any manually set `hydraPlatforms`.

Yes, I think that's fine for now. And if we encounter such a case we can think about that again.
