From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.libX11: fix static build
Date: Tue, 10 Nov 2020 08:33:26 +0000
Message-ID: <103278.c724548551@nixpkgs.nixlore.dev>
In-Reply-To: <103278@nixpkgs.nixlore.dev>
References: <103278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103278#issuecomment-724548551
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Although this allows libX11 to build, I don't think it's built correctly. Things fail to link against libX11, missing some xcb symbols, for example in this test to detect X11: https://gist.github.com/expipiplus1/87201bd0f57325541a365ebf378415cc#file-gistfile1-txt-L5-L36
