From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] rocm-related: implement more derivations
Date: Mon, 26 Dec 2022 07:51:31 +0000
Message-ID: <206995.c1364971010@nixpkgs.nixlore.dev>
In-Reply-To: <206995@nixpkgs.nixlore.dev>
References: <206995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206995#issuecomment-1364971010
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Added the ``typing-extensions`` fix as it's own commit so it's easily revertible when it is fixed.~~
This isn't needed, I actually needed to add ``typing-extensions`` to ``PYTHONPATH``.
