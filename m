From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tokenizers: init at 0.8.0
Date: Thu, 02 Jul 2020 11:55:22 +0000
Message-ID: <91342.c652961780@nixpkgs.nixlore.dev>
In-Reply-To: <91342@nixpkgs.nixlore.dev>
References: <91342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91342#issuecomment-652961780
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I find it highly preferable to build from source if possible. Also, the derivation can be simplified once tokenizers switches to pyo3 0.11.0, since it does not require Rust nightly.

Agree about build from source. I didn't realize that the path of building via ``buildRustPlatform`` was an option (or worth my time), so thanks for demonstrating that :) 🎉 . Also, good to know about pyo3 0.11.0 & non-nightly. When I looked into it ~1-2 months ago, it wasn't an option, so glad to hear things are progressing. I'll probably update ``python3Packages.retworkx`` then in the future to use something like this or ``pyo3``.
