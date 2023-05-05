From: "giorgiga" <giorgiga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Gotemplate init
Date: Fri, 05 May 2023 11:25:31 +0000
Message-ID: <230086.c1536116441@nixpkgs.nixlore.dev>
In-Reply-To: <230086@nixpkgs.nixlore.dev>
References: <230086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230086#issuecomment-1536116441
X-GitHub-Login: giorgiga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Basic functionality tested with:
````sh
nix-shell -I nixpkgs=. -p gotemplate --run 'echo '"'"'{{ "hello world" }}'"'"' | gotemplate'
````
