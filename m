From: "steveej" <steveej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustup: add zlib as runtime dependency
Date: Wed, 02 Sep 2020 14:39:20 +0000
Message-ID: <96855.r480889939@nixpkgs.nixlore.dev>
In-Reply-To: <96855@nixpkgs.nixlore.dev>
References: <96855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96855#pullrequestreview-480889939
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I can confirm that adding `zlib` to a nix-shell environment is required for rust 1.46 to work. It'd be nice to not require that workaround.

Reviewed-by: steveej <steveej@users.noreply.github.com>
