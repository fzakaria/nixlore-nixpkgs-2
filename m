From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goocanvas3: fix cross
Date: Thu, 22 Jun 2023 10:21:02 +0000
Message-ID: <239160.c1602389531@nixpkgs.nixlore.dev>
In-Reply-To: <239160@nixpkgs.nixlore.dev>
References: <239160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239160#issuecomment-1602389531
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

goocanvas2 issue is due to gobject-introspection being in buildInputs instead of nativeBuildInputs
