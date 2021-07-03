From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zsh: fix nixUnstable completions
Date: Sat, 03 Jul 2021 19:44:32 +0000
Message-ID: <128649.c873460645@nixpkgs.nixlore.dev>
In-Reply-To: <128649@nixpkgs.nixlore.dev>
References: <128649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128649#issuecomment-873460645
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nvm, I'll just overrideAttrs and add a postInstall phase to remove it

Yup, that's what I've done in an overlay locally as well :)

Btw as you seem to be using Nix Unstable completions as well, you may want to try out https://github.com/NixOS/nix/pull/4980 (basically support for completing `nix build -f . foo<tab>`). It shouldn't be added to this PR yet and I won't give safety guarantees for now as the patch is only a few hours old, but I'd be happy to get some feedback on this :)
