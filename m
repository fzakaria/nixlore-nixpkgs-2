From: "lblasc" <lblasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stage-2: don't write to /dev/kmsg if booting in container
Date: Wed, 11 Oct 2023 06:49:30 +0000
Message-ID: <254416.c1756954390@nixpkgs.nixlore.dev>
In-Reply-To: <254416@nixpkgs.nixlore.dev>
References: <254416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254416#issuecomment-1756954390
X-GitHub-Login: lblasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've changed the conditional to check for `$container`, problem is reproducible in various container runtimes when booting nixos, I've tested it in on  podman, docker, lxc and nixos containers.
