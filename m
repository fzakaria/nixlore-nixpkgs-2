From: "bouk" <bouk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: only set CC when cross-compiling
Date: Wed, 24 Jun 2020 08:53:26 +0000
Message-ID: <91347.c648689850@nixpkgs.nixlore.dev>
In-Reply-To: <91347@nixpkgs.nixlore.dev>
References: <91347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91347#issuecomment-648689850
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> NOTE I don't really consider workflows using the system compiler as supported, this breaks as soon as you also need to link against a library. I would highly recommend you look in to a workflow with nix-shell (and perhaps direnv) instead.

I can see where you're coming from, but I think there's a lot of use in Nix as a way to set up your system, without always working inside a nix-build/shell context. For me the nix-shell/direnv workflow is still a bit too clunky as it is right now, although I'm considering it.
