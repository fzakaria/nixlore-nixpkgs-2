From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spaceship not installed properly after upgrade - $fpath issue?
Date: Tue, 10 May 2022 00:27:07 +0000
Message-ID: <172213.c1121711860@nixpkgs.nixlore.dev>
In-Reply-To: <172213@nixpkgs.nixlore.dev>
References: <172213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172213#issuecomment-1121711860
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

During these days, the only commit proposed by me is about fcitx5 which isn't affect zsh any more. And I never modify modules of zsh in nixpkgs.

By the way, I'm not a user and maintainer of spaceship-prompt. According to the drv of it, there is no other dependencies for the package. The infomation that you provide shows spacing-prompt can be found by zsh. I think the problem may be caused by your zsh configuration.

I suggest that you can open zsh with `set -x` to check what happened really which may show some error messages.
