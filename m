From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman: enable dns in default bridge
Date: Sun, 26 Mar 2023 22:02:09 +0000
Message-ID: <217225.c1484236762@nixpkgs.nixlore.dev>
In-Reply-To: <217225@nixpkgs.nixlore.dev>
References: <217225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217225#issuecomment-1484236762
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Want to follow upstream defaults so I'm a strong no on changing this.

We can do that if it makes sense but I don't think it makes sense to not have DNS enabled by default. Most if not all people wanting to use podman on nixos would want to turn this on and it makes switching from docker to podman unnecessarily hard.
