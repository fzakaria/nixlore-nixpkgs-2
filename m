From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshd: change authorizedKeysFiles
Date: Sat, 01 Aug 2020 19:56:00 +0000
Message-ID: <94434.r459600237@nixpkgs.nixlore.dev>
In-Reply-To: <94434@nixpkgs.nixlore.dev>
References: <94434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94434#pullrequestreview-459600237
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> If use in default/services/sshd.nix mkForce configuration not working. Result only

You should use `mkForce` for *your* values if needed. This is exactly what this was designed for.
