From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-ci: disable shellcheck to fix build
Date: Sun, 09 May 2021 09:45:54 +0000
Message-ID: <122312.c835768191@nixpkgs.nixlore.dev>
In-Reply-To: <122312@nixpkgs.nixlore.dev>
References: <122312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122312#issuecomment-835768191
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder if there are people relying on their haskell-ci doing shellcheck checks.
> 
> Maybe this warrants an extra-package?

Would also be an option. Since `haskell-ci` is entirely a leaf package, we'd get away with it…
