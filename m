From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: native aarch64-darwin support
Date: Tue, 11 May 2021 02:29:02 +0000
Message-ID: <115235.c837665508@nixpkgs.nixlore.dev>
In-Reply-To: <115235@nixpkgs.nixlore.dev>
References: <115235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115235#issuecomment-837665508
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Figured out why `gcc11Stdenv` was used (it was a typo), `ofborg` is happy now.

We can either:

* Merge this if everyone is happy with TODOs. I don't have a good idea on how to address them, let me know if you do.
* Merge #121772, then retarget this PR into `staging` to avoid conflicts. This sounds like a better option.
