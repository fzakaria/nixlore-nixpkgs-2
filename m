From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cargo-unused-features is installed as "unused-features"
Date: Sat, 22 Jul 2023 15:52:12 +0000
Message-ID: <244815.c1646613914@nixpkgs.nixlore.dev>
In-Reply-To: <244815@nixpkgs.nixlore.dev>
References: <244815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244815#issuecomment-1646613914
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be an intentional decision by upstream

https://github.com/TimonPost/cargo-unused-features/commit/472ecca1708f7a7e764d1251fb847d65b12fd4db#diff-2e9d962a08321605940b5a657135052fbcef87b5e360662bb527c96d9a615542R30

The binary is named `unused-features`, but the repository (and the package) is named `cargo-unused-features`
