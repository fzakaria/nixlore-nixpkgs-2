From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xu4: init at 1.4.3
Date: Sun, 01 Oct 2023 15:24:57 +0000
Message-ID: <181866.c1742114674@nixpkgs.nixlore.dev>
In-Reply-To: <181866@nixpkgs.nixlore.dev>
References: <181866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181866#issuecomment-1742114674
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@WickedSmoke I managed to get 1.1 to build with `faun` but it crashes at startup with:
`xu4: error: Unable to obtain OpenGL resource (gui.png)`
Apparently related to https://github.com/xu4-engine/u4/commit/df18271f490e3fa4913a3535501d47117caa864e ?
