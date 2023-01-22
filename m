From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quarto: allow overriding extra R and Python packages
Date: Sun, 22 Jan 2023 16:48:24 +0000
Message-ID: <211941.c1399540627@nixpkgs.nixlore.dev>
In-Reply-To: <211941@nixpkgs.nixlore.dev>
References: <211941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211941#issuecomment-1399540627
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-review reports:

> Nothing to be built.

This is because this PR doesn't modify the quarto package if the package is not overridden, which is why nixpkgs-review doesn't try to build quarto: the hash is the same as on master. This is also why quarto is not part of your environment.
