From: "szaffarano" <szaffarano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Allow overriding features
Date: Mon, 20 Mar 2023 19:56:05 +0000
Message-ID: <217667.c1476846811@nixpkgs.nixlore.dev>
In-Reply-To: <217667@nixpkgs.nixlore.dev>
References: <217667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217667#issuecomment-1476846811
X-GitHub-Login: szaffarano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there any disadvantage in enabling them all by default?

Hi @fgaz by enabling `strict caller`,  `git-credential-keepassxc` will stop working in non-configured environments (eg., you have to configure the binaries allowed to use it, for instance, git, zsh, fish, etc.).
Also, enabling `notification` will start showing notifications, for instance when someone (eg git) reads a key.

IMHO the second one could be acceptable, but the first one shouldn't be enabled by default.

Thanks!
