From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: Fix various tools wrappers "with packages"
Date: Wed, 03 Mar 2021 00:41:15 +0000
Message-ID: <114902.c789333187@nixpkgs.nixlore.dev>
In-Reply-To: <114902@nixpkgs.nixlore.dev>
References: <114902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114902#issuecomment-789333187
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm on a limited test that it fixes a regression with cross-compiling systemd for armv7.

Tested on top of 0aeba64fb26e4defa0842a942757144659c6e29f
