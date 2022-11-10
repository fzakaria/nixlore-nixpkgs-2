From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlang: 2022.20 -> 2022.43
Date: Thu, 10 Nov 2022 14:54:57 +0000
Message-ID: <197942.c1310414961@nixpkgs.nixlore.dev>
In-Reply-To: <197942@nixpkgs.nixlore.dev>
References: <197942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197942#issuecomment-1310414961
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC we don't use ``tcc`` for this despite it being a default for vlang, somewhere it gets included again.
The solution should be to comment out the linking to ``libgc.a``
We want to only be linking with gcc's libs.
