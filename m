From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boost: Doesn't cross compile
Date: Tue, 09 Feb 2021 00:54:37 +0000
Message-ID: <96336.c775571361@nixpkgs.nixlore.dev>
In-Reply-To: <96336@nixpkgs.nixlore.dev>
References: <96336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96336#issuecomment-775571361
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, actually since that PR was opened (I was testing by checking out the PR, not testing with the merge of it and master — oops), boost on RISC-V has been broken even further by the gcc9 -> gcc10 upgrade, so #105478 isn’t enough to fix it on its own.
