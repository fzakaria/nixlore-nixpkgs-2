From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Obsidian fails to open URLs
Date: Tue, 14 Sep 2021 19:23:38 +0000
Message-ID: <137871.c919448260@nixpkgs.nixlore.dev>
In-Reply-To: <137871@nixpkgs.nixlore.dev>
References: <137871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137871#issuecomment-919448260
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you could use a local clone where you have reverted the pr 
```
inputs.nixpkgs.url = "path:../nixgits/my-nixpkgs";
```
