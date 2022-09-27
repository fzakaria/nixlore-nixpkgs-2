From: "arkivm" <arkivm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python3Packages.debugpy build error under aarch64-darwin
Date: Tue, 27 Sep 2022 19:17:54 +0000
Message-ID: <185289.c1259944224@nixpkgs.nixlore.dev>
In-Reply-To: <185289@nixpkgs.nixlore.dev>
References: <185289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185289#issuecomment-1259944224
X-GitHub-Login: arkivm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for checking @fmoda3.
Also, let's unset `OBJC_DISABLE_INITIALIZE_FORK_SAFETY` in `postCheck`
