From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resholve: use stripped-down python27
Date: Tue, 13 Dec 2022 14:14:45 +0000
Message-ID: <205815.c1348656265@nixpkgs.nixlore.dev>
In-Reply-To: <205815@nixpkgs.nixlore.dev>
References: <205815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205815#issuecomment-1348656265
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nixpkgs-review on this kicked out the same error as the ofborg runs, it looks like:

Maybe it is because of the lack of `openssl` and it is trying to use for some reason in `darwin` and not in `linux` 🤔 ?
