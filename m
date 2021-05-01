From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbsd.libedit: fix build
Date: Sat, 01 May 2021 12:38:50 +0000
Message-ID: <121388.c830626251@nixpkgs.nixlore.dev>
In-Reply-To: <121388@nixpkgs.nixlore.dev>
References: <121388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121388#issuecomment-830626251
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't really understand how this is rebuild-0...

I think it's because netbsd at the top level isn't marked recurseIntoAttrs? (or, at least, netbsdCross which perhaps makes more sense)
