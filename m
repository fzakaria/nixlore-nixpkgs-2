From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github-actions executable updated itself
Date: Mon, 05 Sep 2022 14:46:40 +0000
Message-ID: <187009.c1237152756@nixpkgs.nixlore.dev>
In-Reply-To: <187009@nixpkgs.nixlore.dev>
References: <187009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187009#issuecomment-1237152756
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We could also think about [applying the patch](https://github.com/NixOS/nixpkgs/commit/7c2319905daf9e9142ad68585d3c10dc8c4d5069) again that I used before the `--disableupdate` flag was introduced upstream.

I do not have any issues with my runners, but I also have this patch in my NixOS overlays.  I think it would be a good idea to reapply this patch.

Another possible solution is to let this run in an FHS environment and update itself.
