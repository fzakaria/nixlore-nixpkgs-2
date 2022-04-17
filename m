From: "zaphar" <zaphar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs podman and qemu on darwin don't play well together
Date: Sun, 17 Apr 2022 22:40:51 +0000
Message-ID: <169118.c1100961143@nixpkgs.nixlore.dev>
In-Reply-To: <169118@nixpkgs.nixlore.dev>
References: <169118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169118#issuecomment-1100961143
X-GitHub-Login: zaphar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is sort of a bug and sort of not. podman is still useable if you manage the qemu machines yourself on darwin or connect to remote machines. However, I think most podman users will expect the `podman machine` incantantions` to work.
