From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchCargoTarball: make it work with sandbox
Date: Sat, 08 Jan 2022 21:06:32 +0000
Message-ID: <154030.c1008153667@nixpkgs.nixlore.dev>
In-Reply-To: <154030@nixpkgs.nixlore.dev>
References: <154030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154030#issuecomment-1008153667
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is something wrong with nix here. The /bin/sh should be mapped in the sandbox as it is required for POSIX compliance.
