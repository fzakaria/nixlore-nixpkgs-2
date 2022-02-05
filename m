From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kanidm: init at 1.1.0-alpha.8, add module
Date: Sat, 05 Feb 2022 22:09:59 +0000
Message-ID: <143134.r873969713@nixpkgs.nixlore.dev>
In-Reply-To: <143134@nixpkgs.nixlore.dev>
References: <143134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143134#pullrequestreview-873969713
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There seem to be two competing implementations and it probably makes sense to take the best of both worlds.

- This implementation seems to have support for domain name migrations and considers the different synchronization roles.

- Flakebis module implementation support multiple daemons and has PAM/NSSwitch integration. Also I very much like the hardening done in that module.

- Also there is at least a third implementation by @andir at https://git.rammhold.de/kanidm-nix/tree/ that can be used for inspiration.

Build-tested on both aarch64-linux and x86-64.

Would be sad to see this go stale. Kanidm looks very promising and I'm looking forward to using it for OIDC and RADIUS in the near future.
