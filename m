From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: inject xdg-open into wrappers as $PATH suffix
Date: Tue, 16 Aug 2022 16:22:03 +0000
Message-ID: <181171.c1216863484@nixpkgs.nixlore.dev>
In-Reply-To: <181171@nixpkgs.nixlore.dev>
References: <181171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181171#issuecomment-1216863484
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is great! It makes a fix for #160923 a lot less intrusive as you can just provide a better `xdg-open` on the path instead of rebuilding everything.
