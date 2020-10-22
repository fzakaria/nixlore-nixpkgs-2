From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta.nix: Fix message for `nix build` users as well
Date: Thu, 22 Oct 2020 18:20:02 +0000
Message-ID: <101367.c714673574@nixpkgs.nixlore.dev>
In-Reply-To: <101367@nixpkgs.nixlore.dev>
References: <101367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101367#issuecomment-714673574
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It depends on what you define as "proper". The use case I had in mind, (which was not specific enough indeed) is testing updates via e.g `nix build .#zoom-us` or `nix profile install nixpkgs#zoom-us`. I've adjusted the trace message according to your recommendation - it recommends not using `--impure` and it mentions it's an issue specific to `#` flakes syntax.

You can easily avoid flakes by using `nix build -f . zoom-us` instead. Flakes are experimental and I would say they should be avoided for now.
