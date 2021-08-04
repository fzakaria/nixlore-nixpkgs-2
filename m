From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Nodejs fix darwin build
Date: Wed, 04 Aug 2021 10:18:38 +0000
Message-ID: <132543.c892541551@nixpkgs.nixlore.dev>
In-Reply-To: <132543@nixpkgs.nixlore.dev>
References: <132543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132543#issuecomment-892541551
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding libc headers from `Libsystem` can break libc++. You could try working that around with something like https://github.com/NixOS/nixpkgs/commit/d9a35ea925b5abd35342dced845a4964a4e77241#diff-43c44407289c7e60990a9cf2a6b437abebd9b18253bf34a8bd74da250d43d729R176-R181
