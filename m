From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] topgrade: fix build on darwin
Date: Tue, 05 Jul 2022 13:06:35 +0000
Message-ID: <179880.c1175038588@nixpkgs.nixlore.dev>
In-Reply-To: <179880@nixpkgs.nixlore.dev>
References: <179880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179880#issuecomment-1175038588
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you please try to upstream this so that we can drop the patch with the next release?

It can be compiled correctly without nix on darwin. It looks like the real problem should be in the apple sdk provided by nix, this patch is just a trick to bypass it. So maybe it is not a good idea to commit it to the upstream.
