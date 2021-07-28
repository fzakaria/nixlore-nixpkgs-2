From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: preload sqlcipher library from nixpkgs
Date: Wed, 28 Jul 2021 19:20:13 +0000
Message-ID: <131843.r717375497@nixpkgs.nixlore.dev>
In-Reply-To: <131843@nixpkgs.nixlore.dev>
References: <131843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131843#pullrequestreview-717375497
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

+1 for the idea but we should think this through first. IIRC we initially decided against using SQLCipher from Nixpkgs due to concerns about compatibility (hopefully this shouldn't be an issue but I haven't looked into it - would be welcome if you have time to look into that and could provide some references) and sticking with upstream's decisions. That said `better_sqlite3.node` is far from ideal...

Also: I'd like to have a dedicated maintainer for `sqlcipher` in Nixpkgs. I can (co-)maintain it but I'd like to have a second maintainer, if possible.
