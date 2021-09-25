From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zola doesn't build on my M1 Darwin
Date: Sat, 25 Sep 2021 16:34:24 +0000
Message-ID: <139208.c927148469@nixpkgs.nixlore.dev>
In-Reply-To: <139208@nixpkgs.nixlore.dev>
References: <139208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139208#issuecomment-927148469
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Artturin I'll probably ask about this on Discourse since it's unrelated to this issue but I was hoping that my Darwin machine would run the `nixUnstable` I install through the flake that makes up my dotfiles. So hopefully taking channels out of the equation, but I think that's not how it works, so I'll look into this, thanks.



that should be possible but `nix-shell` uses channels while `nix shell` uses flakes. remove your channels to be sure that you're using flakes instead of channels
