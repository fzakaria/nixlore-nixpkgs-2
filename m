From: "exFalso" <exFalso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Docker 20.10 fixes
Date: Mon, 01 Feb 2021 15:31:51 +0000
Message-ID: <109447.c770942739@nixpkgs.nixlore.dev>
In-Reply-To: <109447@nixpkgs.nixlore.dev>
References: <109447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109447#issuecomment-770942739
X-GitHub-Login: exFalso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does *not* work, I'm experiencing the socket issue (`failed to load listeners: no sockets found via socket activation`).
If I change `fd://` to `unix://` it works
