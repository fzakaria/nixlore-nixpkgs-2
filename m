From: "jacereda" <jacereda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sysbench crashes on x86-64 machines without AVX
Date: Wed, 14 Apr 2021 18:36:04 +0000
Message-ID: <119446.c819743855@nixpkgs.nixlore.dev>
In-Reply-To: <119446@nixpkgs.nixlore.dev>
References: <119446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119446#issuecomment-819743855
X-GitHub-Login: jacereda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream sources aren't using any `-march`/`-mcpu`/`-mtune` flag.
