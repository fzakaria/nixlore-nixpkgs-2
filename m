From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-limit: fix build on darwin
Date: Mon, 10 May 2021 07:02:54 +0000
Message-ID: <122383.c836268590@nixpkgs.nixlore.dev>
In-Reply-To: <122383@nixpkgs.nixlore.dev>
References: <122383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122383#issuecomment-836268590
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's solving this failure on Hydra: https://hydra.nixos.org/build/142495108/nixlog/2

Libiconv is a common theme on darwin, it seems. On Linux, it's part of glibc, on darwin, it's separate.
