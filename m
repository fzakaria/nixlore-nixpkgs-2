From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: npm prettier
Date: Mon, 14 Jun 2021 19:03:13 +0000
Message-ID: <126804.c860921762@nixpkgs.nixlore.dev>
In-Reply-To: <126804@nixpkgs.nixlore.dev>
References: <126804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126804#issuecomment-860921762
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It’s already there: `nix-env -iA nixpkgs.nodePackages.prettier`.

(Although this is admittedly hard to discover with tools like `nix search`, since `nodePackages` does not have `recurseIntoAttrs`.)
