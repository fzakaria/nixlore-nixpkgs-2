From: "qbit" <qbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Electron app (Obsidian) launches black screen
Date: Thu, 17 Aug 2023 12:54:23 +0000
Message-ID: <249287.c1682236165@nixpkgs.nixlore.dev>
In-Reply-To: <249287@nixpkgs.nixlore.dev>
References: <249287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249287#issuecomment-1682236165
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"Permission denied" makes me think the user you are running obsidian as needs to be in an extra group.

What are the permissions on `/run/opengl-driver/lib/dri/` ? What's reported by `id` when run as your user?
