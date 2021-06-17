From: "dmivankov" <dmivankov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: size_ < capacity_' failed. error trying to install chromium package
Date: Thu, 17 Jun 2021 09:28:29 +0000
Message-ID: <122504.c863084599@nixpkgs.nixlore.dev>
In-Reply-To: <122504@nixpkgs.nixlore.dev>
References: <122504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122504#issuecomment-863084599
X-GitHub-Login: dmivankov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hitting this after upgrading to NixOS 21.05
> installing 'chromium-91.0.4472.101'
nix-env: src/libexpr/attr-set.hh:54: void nix::Bindings::push_back(const nix::Attr&): Assertion `size_ < capacity_' failed.
Aborted (core dumped)
