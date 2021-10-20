From: "robintown" <robintown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "linux_testing_bcachefs: upstream tarballs rather patchsets"
Date: Wed, 20 Oct 2021 19:41:21 +0000
Message-ID: <142399.r784921798@nixpkgs.nixlore.dev>
In-Reply-To: <142399@nixpkgs.nixlore.dev>
References: <142399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142399#pullrequestreview-784921798
X-GitHub-Login: robintown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'd prefer to keep the package for now, as the NixOS module that comes with it is useful, and those depending on the package can easily swap in their preferred workaround with an overlay for the time being. Hopefully a rebase isn't too far off.

Reviewed-by: robintown <robintown@users.noreply.github.com>
