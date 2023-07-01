From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headless: Don't use deprecated vesa.
Date: Sat, 01 Jul 2023 08:16:52 +0000
Message-ID: <178610.c1615664533@nixpkgs.nixlore.dev>
In-Reply-To: <178610@nixpkgs.nixlore.dev>
References: <178610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178610#issuecomment-1615664533
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah the test fails on master with the same error. And the one test importing this module runs successfully (`nixos/tests/amazon-init-shell.nix`) 

I will merge this since it looks good to me, is approved by another person as well.
