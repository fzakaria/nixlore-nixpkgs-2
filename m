From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Multiple `allowUnfreePredicate`s should compose with `or`
Date: Wed, 31 May 2023 12:37:52 +0000
Message-ID: <197325.c1570157210@nixpkgs.nixlore.dev>
In-Reply-To: <197325@nixpkgs.nixlore.dev>
References: <197325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197325#issuecomment-1570157210
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue, if I understand it correctly, is that `nixpkgs.config` is not handled as modules like other options. So the typical merging algorithm is not applied. Or at least, I can't find any place where this option is declared.
