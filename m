From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking Issue] `__structuredAttrs` TODOs and FIXMEs
Date: Mon, 03 Aug 2026 18:42:36 +0000
Message-ID: <205690.c5170368572@nixpkgs.nixlore.dev>
In-Reply-To: <205690@nixpkgs.nixlore.dev>
References: <205690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205690#issuecomment-5170368572
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My new branch https://github.com/SFrijters/nixpkgs/tree/lowlevel-structuredattrs-phase2 is currently being extended and tested. I want to see how close I can get to `nixpkgs.hello` having the same closure whether or not `strictDepsByDefault` / `structuredAttrsByDefault` are enabled on the instance of nixpkgs before I get bored or frustrated. I'm not quite sure how minimal-bootstrap fits into this though.

I've done the exact same thing recently, but hasn't opened any PRs for it yet. It's a bit messy, mostly squashed into a single commit:
https://github.com/SandaruKasa/nixpkgs/tree/bootstrap-cool
