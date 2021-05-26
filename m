From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc should be patched to look for /etc/protocols in /nix/store
Date: Wed, 26 May 2021 16:05:26 +0000
Message-ID: <124401.c848901579@nixpkgs.nixlore.dev>
In-Reply-To: <124401@nixpkgs.nixlore.dev>
References: <124401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124401#issuecomment-848901579
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess rather than hardcode, I am advocating for something similar to make an environment variable override.
It's just a bummer than out-of-the-box on Debian, Nix can cause failures since glibc does not find these files.
Maybe a fallback to an entry in the /nix/store ?

I'll read the pivot link thanks.
