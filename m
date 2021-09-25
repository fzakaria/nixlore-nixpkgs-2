From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rPackages: mark packages as broken when generating package sets
Date: Sat, 25 Sep 2021 20:58:59 +0000
Message-ID: <139312.c927182063@nixpkgs.nixlore.dev>
In-Reply-To: <139312@nixpkgs.nixlore.dev>
References: <139312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139312#issuecomment-927182063
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

maintainers/scripts/pluginupdate.py defines an abstract Editor class (I had hoped to rename it to Ecosystem) that can be derived for specific ecosystems, it is currently used in vim/kakoune/lua (maintainers/scripts/update-luarocks-packages) and could be implemented for R. Little is assumed so  it should still be possible to implement what you mentioned (converting from md5 to sha256). For instance the lua generator adds to each package the lua versions they are valid for. 

I dont use R so I would rather let someone using it merge. Looks ok.
