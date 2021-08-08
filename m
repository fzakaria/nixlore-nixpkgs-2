From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vieb: use p7zip instead precompiled 7z binary
Date: Sun, 08 Aug 2021 14:45:57 +0000
Message-ID: <133151.c894808364@nixpkgs.nixlore.dev>
In-Reply-To: <133151@nixpkgs.nixlore.dev>
References: <133151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133151#issuecomment-894808364
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm hesitant to just copy in nixpkgs's 7zip executable into the node_modules/7zip-bin directory 

that's exactly what I was thinking about. A symlink would be even better. Can you elaborate how this would be fragile?
