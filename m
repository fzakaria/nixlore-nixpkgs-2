From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Avoid lots of empty lines in /etc/pam.d/ files
Date: Thu, 11 Nov 2021 07:55:12 +0000
Message-ID: <145286.c966068855@nixpkgs.nixlore.dev>
In-Reply-To: <145286@nixpkgs.nixlore.dev>
References: <145286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145286#issuecomment-966068855
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fair enough, @bjornfor; I'll give it a try based on what looks like a good pattern at the bottom of the same file.

That said, I have a major hole in my understanding of Nix which I'm hoping someone might help with: _how do I build and verify the result of a single file_ like nixos/modules/security/pam.nix on its own? Is that possible, or do I have to build another package which depends on it just to see whether it works?
