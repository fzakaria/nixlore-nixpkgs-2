From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-zsh-completions: remove broken _nix completion function
Date: Sat, 26 Nov 2022 22:42:38 +0000
Message-ID: <202750.c1328125763@nixpkgs.nixlore.dev>
In-Reply-To: <202750@nixpkgs.nixlore.dev>
References: <202750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202750#issuecomment-1328125763
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, it seems as if the linked repository is used for regular zsh completions, and this *only* for nix-zsh completion, so removing `_nix` from it makes it redundant.

Shouldn't we then check if deprecation is possible?
