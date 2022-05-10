From: "bergkvist" <bergkvist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wrapGAppsHook taints build environment with wrong/its stdenv
Date: Tue, 10 May 2022 11:11:47 +0000
Message-ID: <172249.c1122250891@nixpkgs.nixlore.dev>
In-Reply-To: <172249@nixpkgs.nixlore.dev>
References: <172249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172249#issuecomment-1122250891
X-GitHub-Login: bergkvist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I remember I was stuck on that codesign_allocate error for some time while working on the fix for aarch64-darwin - and that adding cc to deps made the error go away. I don't think I dug much deeper into the underlying cause after that.
