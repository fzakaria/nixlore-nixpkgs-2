From: "kaldonir" <kaldonir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Integer comparison bug with /bin/sh in nix-build
Date: Mon, 04 Jan 2021 10:39:19 +0000
Message-ID: <107145.c753898767@nixpkgs.nixlore.dev>
In-Reply-To: <107145@nixpkgs.nixlore.dev>
References: <107145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107145#issuecomment-753898767
X-GitHub-Login: kaldonir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, makes sense. The intended way to work around third-party scripts would be to nixify them with `patchShebang` anyways, to run it reproducibly.
