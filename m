From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta.nix: fix `checkMetaRecursively` option
Date: Thu, 13 Oct 2022 21:28:32 +0000
Message-ID: <195120.c1278198167@nixpkgs.nixlore.dev>
In-Reply-To: <195120@nixpkgs.nixlore.dev>
References: <195120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195120#issuecomment-1278198167
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nevermind - removing it entirely doesn't work because I didn't realise that it [already checks for extraneous attrs](https://gist.github.com/GrahamcOfBorg/c76fd4d3e3c0f78415d08c716da6c1c3) - changed to `unspecified` instead
