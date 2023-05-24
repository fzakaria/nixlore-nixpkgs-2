From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: enable Rust (rust-for-linux) in kernel builds (pkgs.linuxKernel.manualConfig)
Date: Wed, 24 May 2023 08:58:41 +0000
Message-ID: <232861.c1560720430@nixpkgs.nixlore.dev>
In-Reply-To: <232861@nixpkgs.nixlore.dev>
References: <232861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232861#issuecomment-1560720430
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One issue that this PR still has is that bindgen builds against the wrong clang version. But there are more issues probably. I would propose to package the bindgen version the kernel wants with the clang version it needs (13?).

I can work on resurrecting #179581, but wouldn't mind if someone beats me to it. :)
