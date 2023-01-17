From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-install: only mount if root
Date: Tue, 17 Jan 2023 15:50:50 +0000
Message-ID: <211218.c1385634119@nixpkgs.nixlore.dev>
In-Reply-To: <211218@nixpkgs.nixlore.dev>
References: <211218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211218#issuecomment-1385634119
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found a nicer solution: `nixos-enter` is already unsharing the mount namespace, so I'll just add these commands to its invocation with `-c`.
