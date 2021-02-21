From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux: make sure all config options have the same value
Date: Sun, 21 Feb 2021 15:16:01 +0000
Message-ID: <90065.c782873824@nixpkgs.nixlore.dev>
In-Reply-To: <90065@nixpkgs.nixlore.dev>
References: <90065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90065#issuecomment-782873824
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would suggest adding `mkDefault` all over `common-config.nix` to be honest. The hardened config should also have `MODULES = n` and that is going to cause all kinds of messes anyways :)
