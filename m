From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: 'xlibs' has been renamed to/replaced by 'xorg'
Date: Thu, 13 Oct 2022 02:02:33 +0000
Message-ID: <195725.c1276928511@nixpkgs.nixlore.dev>
In-Reply-To: <195725@nixpkgs.nixlore.dev>
References: <195725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195725#issuecomment-1276928511
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add this to your config maybe it`ll give a better error
 ```nix
nixpkgs.config = { allowAliases = false; };
```
