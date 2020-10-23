From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta.nix: Fix message for `nix build` users as well
Date: Fri, 23 Oct 2020 05:56:15 +0000
Message-ID: <101367.c714931517@nixpkgs.nixlore.dev>
In-Reply-To: <101367@nixpkgs.nixlore.dev>
References: <101367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101367#issuecomment-714931517
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Providing instructions for flakes makes the error message more noisy for users who don't use flakes.

However, I think an improvement is still possible. It's possible to recognize whether an user is using flakes or not and provide a different message depending on that.

That being said, I think there should be a way to pass configuration options into Nix flakes, it's just that it wasn't implemented yet. Worth noting that this isn't `--impure` however, as `--impure` does way too much.
