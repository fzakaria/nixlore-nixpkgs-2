From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tokenizers: init at 0.8.0
Date: Thu, 02 Jul 2020 04:51:37 +0000
Message-ID: <91342.c652779966@nixpkgs.nixlore.dev>
In-Reply-To: <91342@nixpkgs.nixlore.dev>
References: <91342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91342#issuecomment-652779966
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I had a similar issue when packaging `python3Packages.retworkx` which uses `pyo3` #84945, I'm honestly amazed that you got this to work at all. My solution was to use a pre-compiled wheel, which looks like it might be an option here? https://pypi.org/project/tokenizers/#files

I find it highly preferable to build from source if possible. Also, the derivation can be simplified once tokenizers switches to pyo3 0.11.0, since it does not require Rust nightly.
