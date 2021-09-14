From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim 0.5.0 fails to build
Date: Tue, 14 Sep 2021 14:46:08 +0000
Message-ID: <137829.c919222118@nixpkgs.nixlore.dev>
In-Reply-To: <137829@nixpkgs.nixlore.dev>
References: <137829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137829#issuecomment-919222118
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could it be that you specified a custom neovim `package` in `home-manager`? If so, the package is probably invalid.

It looks like something other than unwrapped `neovim` is passed to the wrapper
