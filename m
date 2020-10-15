From: "aaronjanse" <aaronjanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] buildRustPackage: support custom targets
Date: Thu, 15 Oct 2020 05:54:47 +0000
Message-ID: <95542.c708915432@nixpkgs.nixlore.dev>
In-Reply-To: <95542@nixpkgs.nixlore.dev>
References: <95542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95542#issuecomment-708915432
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the commits @Ericson2314!

> We should write that small blog os test soon too.

Definitely. Half of my time following the blog os tutorial was getting sysroot stuff to work (which is by no means the fault of the tutorial author who kindly spends a lot of time helping readers debug issues).

I just pushed code that keeps `tools` and `stdarch` in rustcSrc then uses rustcSrc for the sysroot, increasing the size of the rustcSrc derivation output from 13 MB to 32 MB. Is this acceptable?
