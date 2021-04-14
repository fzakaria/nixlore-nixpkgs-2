From: "jacereda" <jacereda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sysbench crashes on x86-64 machines without AVX
Date: Wed, 14 Apr 2021 20:28:17 +0000
Message-ID: <119446.c819810394@nixpkgs.nixlore.dev>
In-Reply-To: <119446@nixpkgs.nixlore.dev>
References: <119446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119446#issuecomment-819810394
X-GitHub-Login: jacereda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wrong, there's indeed an upstream detection for the host CPU that, on some boxes, ends up using a `-march=xxx` flag. Passing `--with-gcc-arch=uknown` to `configure` seems to fix this problem.
