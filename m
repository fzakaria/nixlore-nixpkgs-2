From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unbound: enable tests
Date: Mon, 22 Nov 2021 14:27:16 +0000
Message-ID: <144762.c975583003@nixpkgs.nixlore.dev>
In-Reply-To: <144762@nixpkgs.nixlore.dev>
References: <144762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144762#issuecomment-975583003
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke `unbound-full` build.  I don't get why.  Example: https://hydra.nixos.org/build/158721793

I can't see it as default anywhere, though I suspect it may be popular in the NixOS service.
