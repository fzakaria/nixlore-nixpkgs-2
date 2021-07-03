From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zsh: fix nixUnstable completions
Date: Sat, 03 Jul 2021 19:31:57 +0000
Message-ID: <128649.c873459206@nixpkgs.nixlore.dev>
In-Reply-To: <128649@nixpkgs.nixlore.dev>
References: <128649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128649#issuecomment-873459206
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ma27 is there a simple filter function for derivations, or would I need to do a simple `mkDerivation`?

#### update
nvm, I'll just overrideAttrs and add a postInstall phase to remove it
