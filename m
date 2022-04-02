From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.11] perlPackages.CompressRawZlib: doCheck = false; for now
Date: Sat, 02 Apr 2022 08:51:40 +0000
Message-ID: <166910.c1086593875@nixpkgs.nixlore.dev>
In-Reply-To: <166910@nixpkgs.nixlore.dev>
References: <166910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166910#issuecomment-1086593875
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- I'm filing this at 21.11, as that's about to be finished, but soon we'll also want to address it in staging-next (or master later).  It's possible that upstream will better analyze the failure in the meantime.
- I checked building `libreoffice` and `hydra-unstable`.  Missing `libreoffice*` would surely cause upgrading issues to many users, perhaps leaving their systems with insecure zlib instead.
