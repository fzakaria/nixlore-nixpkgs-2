From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailutils: fix testsuite failure caused by unsupported weak hashes
Date: Mon, 10 Apr 2023 15:13:10 +0000
Message-ID: <224196.c1501939263@nixpkgs.nixlore.dev>
In-Reply-To: <224196@nixpkgs.nixlore.dev>
References: <224196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224196#issuecomment-1501939263
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would also like to see this merged in some form; to tide myself over I have `myMailutils = pkgs.mailutils.override { libxcrypt = pkgs.libxcrypt-legacy; };` (other customizations not shown here).
