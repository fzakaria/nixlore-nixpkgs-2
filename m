From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc should be patched to look for /etc/protocols in /nix/store
Date: Wed, 30 Jun 2021 15:57:10 +0000
Message-ID: <124401.c871526572@nixpkgs.nixlore.dev>
In-Reply-To: <124401@nixpkgs.nixlore.dev>
References: <124401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124401#issuecomment-871526572
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow; I spent time trying to dig through the glibc code @Mic92 -- intense.
The getproto code is very macro heavy
