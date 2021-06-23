From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Shells installed via Nix are not included in `/etc/shells`
Date: Wed, 23 Jun 2021 17:15:13 +0000
Message-ID: <127924.c867016991@nixpkgs.nixlore.dev>
In-Reply-To: <127924@nixpkgs.nixlore.dev>
References: <127924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127924#issuecomment-867016991
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The NixOS configuration adds `pkgs.fish` to `system.environmentPackages` among other things.
