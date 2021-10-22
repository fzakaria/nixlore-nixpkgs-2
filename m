From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: swift fails to build: 'linux/cyclades.h' file not found
Date: Fri, 22 Oct 2021 02:54:16 +0000
Message-ID: <142531.c949244699@nixpkgs.nixlore.dev>
In-Reply-To: <142531@nixpkgs.nixlore.dev>
References: <142531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142531#issuecomment-949244699
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Certainly, that patch was only needed since bumping our userspace linux headers from 5.12 to 5.14, so I would expect any commit before that would work.

According to Hydra, https://hydra.nixos.org/build/154583050 (3d85bb08106a3d32350df2786fda62aa7fd49cd8) was the most recent success.
