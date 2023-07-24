From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tpm2-pytss: fixup build
Date: Mon, 24 Jul 2023 05:08:25 +0000
Message-ID: <245139.c1647217598@nixpkgs.nixlore.dev>
In-Reply-To: <245139@nixpkgs.nixlore.dev>
References: <245139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245139#issuecomment-1647217598
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about using `hardeningDisable = [ "fortify" ];` instead of patching? Will that work?
