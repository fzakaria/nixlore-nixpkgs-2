From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s_1_26: 1.26.4+k3s1 -> 1.26.5+k3s1
Date: Thu, 06 Jul 2023 00:35:03 +0000
Message-ID: <239030.c1622739326@nixpkgs.nixlore.dev>
In-Reply-To: <239030@nixpkgs.nixlore.dev>
References: <239030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239030#issuecomment-1622739326
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since https://github.com/NixOS/nixpkgs/pull/239204 merged, I've rebased this to remove the update script change (which was duplicated there), and to also remove the `multicallContainerd` builder option, since it's not needed anymore.

Tests still pass
