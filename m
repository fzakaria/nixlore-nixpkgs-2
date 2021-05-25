From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc should be patched to look for /etc/protocols in /nix/store
Date: Tue, 25 May 2021 17:28:03 +0000
Message-ID: <124401.c848071282@nixpkgs.nixlore.dev>
In-Reply-To: <124401@nixpkgs.nixlore.dev>
References: <124401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124401#issuecomment-848071282
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The file in _glibc_ is hardcoded.
For instance on a Debian installation you must have `sudo apt-get install -y netbase`.

Ultimately shouldn't everything be self-contained to the /nix/store ?
Seems like it's less of a problem on NixOS but on Nix on other Linux distributions it should reading from another nixpkg similar to LOCAL_ARCHIVE.
