From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rust: bring back 1.65 for aarch64-linux
Date: Wed, 04 Jan 2023 20:47:39 +0000
Message-ID: <209078.c1371401732@nixpkgs.nixlore.dev>
In-Reply-To: <209078@nixpkgs.nixlore.dev>
References: <209078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209078#issuecomment-1371401732
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A temporary solution would be, as in #201485, to switch to `gcc11Stdenv` and pass `-lgcc` to `NIX_LDFLAGS`.
