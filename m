From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: provide sshd hardening profile/settings
Date: Sat, 06 Sep 2025 20:13:36 +0000
Message-ID: <193407.c3263179869@nixpkgs.nixlore.dev>
In-Reply-To: <193407@nixpkgs.nixlore.dev>
References: <193407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193407#issuecomment-3263179869
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you considered using `ssh-audit`? There's a [test of a locked-down configuration](https://github.com/l0b0/nixpkgs/blob/master/nixos/tests/ssh-audit.nix).
