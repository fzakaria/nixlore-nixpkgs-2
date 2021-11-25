From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qemu, runInLinuxVM: fix KVM availability check
Date: Thu, 25 Nov 2021 00:28:18 +0000
Message-ID: <125948.c978559626@nixpkgs.nixlore.dev>
In-Reply-To: <125948@nixpkgs.nixlore.dev>
References: <125948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125948#issuecomment-978559626
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The important change here is fixing the definition of `WARNCOL`, but I think everything else I've pointed out is also worth considering.

Thanks for the review. I have addressed everything except for not dropping the `-cpu` parameter, and I hope 88899a82dac3c78805b28c490259f1a4c3dc82f8 does what you meant with `passAsFile` since I had not used that feature before.

From comparing run times I can also confirm that hardware acceleration works still works with `-cpu qemu64`.
