From: "zoranbosnjak" <zoranbosnjak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnutls does not build with pkgsMusl
Date: Fri, 28 Mar 2025 07:01:10 +0000
Message-ID: <119568.c2760392037@nixpkgs.nixlore.dev>
In-Reply-To: <119568@nixpkgs.nixlore.dev>
References: <119568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119568#issuecomment-2760392037
X-GitHub-Login: zoranbosnjak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat 
It looks like regression problem. I am working with `nixpkgs-24.11`, but the same problem is on `master`.

This is the current `HEAD` release (2025-03-27), where it fails to build with `pkgsMusl`:
e90d26067086bdaf5901ca9fdb6d8b64ba79c71a 

It works fine in revision (2024-12-26): 
d49da4c08359e3c39c4e27c74ac7ac9b70085966

I also fails with the  latet `master HEAD` (2025-03-27) 
8e9107c1aa8be89e911d2f33eab9d2bd589509f5

Steps to reproduce are the same as described above. 

@Uthar would you please reopen the issue. I don't have permissions.
