From: "Niols" <Niols@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pixelfed nixos module can't serve images
Date: Wed, 22 Jan 2025 21:35:33 +0000
Message-ID: <235147.c2608319410@nixpkgs.nixlore.dev>
In-Reply-To: <235147@nixpkgs.nixlore.dev>
References: <235147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235147#issuecomment-2608319410
X-GitHub-Login: Niols
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By adding `nginx` to the `pixelfed` group, we allow easy escalation from `nginx` to the Pixelfed instance, but that's basically by design of Pixelfed, so there isn't much that we can do. By running them as the same user, however, we also allow escalation from Pixelfed to `nginx`, and I think we should avoid that.
