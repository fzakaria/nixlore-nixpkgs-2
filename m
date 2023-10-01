From: "exi" <exi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix broken genJqSecretsReplacementSnippet for jq 1.7
Date: Sun, 01 Oct 2023 19:25:24 +0000
Message-ID: <257932.c1742175648@nixpkgs.nixlore.dev>
In-Reply-To: <257932@nixpkgs.nixlore.dev>
References: <257932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257932#issuecomment-1742175648
X-GitHub-Login: exi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@brotherdust how did you test this? Did you just override the gitlab package, or did you point your nixpkgs to this commit/master?

Just the package won't work, you need to take nixpkgs as a whole because it's a module and not a package thats broken.

Since my nixOS is flake based, i just pointed the nixpkgs input to the new thing and it worked.
