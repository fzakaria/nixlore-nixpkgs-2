From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github-actions executable updated itself
Date: Wed, 17 Aug 2022 06:24:41 +0000
Message-ID: <187009.c1217513654@nixpkgs.nixlore.dev>
In-Reply-To: <187009@nixpkgs.nixlore.dev>
References: <187009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187009#issuecomment-1217513654
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it is a good guideline to always backport. We could also think about [applying the patch](https://github.com/NixOS/nixpkgs/commit/7c2319905daf9e9142ad68585d3c10dc8c4d5069) again that I used before the `--disableupdate` flag was introduced upstream.
