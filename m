From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security.gnupg: provisioning GnuPG-protected secrets through the Nix store
Date: Fri, 11 Dec 2020 07:54:30 +0000
Message-ID: <93659.c743036089@nixpkgs.nixlore.dev>
In-Reply-To: <93659@nixpkgs.nixlore.dev>
References: <93659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93659#issuecomment-743036089
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Opt-out `security.gnupg.agent.enable` by default because it can now be enabled without any secret configured. Useful to start `gpg-agent.service` in a first rebuild without blocking indefinitely when sending secret that can't be installed because the password could not have been sent before that first rebuild activating `gpg-agent.service`, as explained in the updated intro.
