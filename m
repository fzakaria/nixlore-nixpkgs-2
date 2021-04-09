From: "jdelStrother" <jdelStrother@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Fri, 09 Apr 2021 13:32:20 +0000
Message-ID: <105026.c816684692@nixpkgs.nixlore.dev>
In-Reply-To: <105026@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#issuecomment-816684692
X-GitHub-Login: jdelStrother
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems as I am wrong, maybe the problem is my m1 Mac? At least rustc is no trying to build, whereas it told me like 60 minutes ago that ~12 dependencies could not be build. Will write again when I can confirm that my rustc builds and works.

@Kloenk prior to https://github.com/NixOS/nixpkgs/pull/105026/commits/d84d7f43d09567b35c28e1f59d8f679956fb7305, ImageMagick7 wasn't working for me, due to libheif depending on rust. After pulling @thefloweringash's latest update it seems fine.

I'm still struggling with a few ruby dependencies on aarch64-darwin, but have been able to get most of our toolchain running natively on M1 thanks to this branch. Would be great to see it merged to master.
