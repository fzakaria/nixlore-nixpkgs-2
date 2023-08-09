From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frappe-bench: init at 5.16.1
Date: Wed, 09 Aug 2023 08:27:51 +0000
Message-ID: <214800.c1670894008@nixpkgs.nixlore.dev>
In-Reply-To: <214800@nixpkgs.nixlore.dev>
References: <214800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214800#issuecomment-1670894008
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@s1341 To get a feel, at this point, you could indeed try something like: `nix run github:blaggacao/frappix#x86_64-linux.src.tests.frappe.driver` ⌛️

I published an undocumented preview / initial commit.

Have a coffee at hand, no cache setup (yet), but a lot of deps actually landed in `master` meanwhile, making the situation a little better.

You'll see how a Nix-approach is an antidote to `bench` (the frappe tool, not the framework) and how that reduces the code surface of the `bench` CLI substitute to ~20 lines of almost trivial python.

In the patch section of the packaging (of `frappe` / `erpnext`) you'll see a series of serious pay back of upstream technical debt that I'm slowly working through with `@ankush`.
