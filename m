From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc should be patched to look for /etc/protocols in /nix/store
Date: Tue, 25 May 2021 18:03:09 +0000
Message-ID: <124401.c848094937@nixpkgs.nixlore.dev>
In-Reply-To: <124401@nixpkgs.nixlore.dev>
References: <124401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124401#issuecomment-848094937
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not really following your logic @vcunat: reading files outside of the /nix/store and relying on the environment though is antithesis to the concept of Nix and it's versioning.

I think this aligns close to many other similar patches such as that to clang/gcc to not read from default library paths or the locales as mentioned.
