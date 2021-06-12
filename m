From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sway: Extend the default configuration for NixOS
Date: Sat, 12 Jun 2021 20:25:21 +0000
Message-ID: <122605.c860104534@nixpkgs.nixlore.dev>
In-Reply-To: <122605@nixpkgs.nixlore.dev>
References: <122605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122605#issuecomment-860104534
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NilsIrl huh, that sounds very strange (unless you're SSHing to your own machine and the same user). Shouldn't be related though (and it's easy to test). I quickly tested running `gpg --quick-gen-key` via SSH on a remote server and that works as expected. Anyway, this should get a dedicated issue if it's really Nixpkgs related.
