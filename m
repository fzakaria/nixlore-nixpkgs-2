From: "cherryblossom000" <cherryblossom000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Idris2: compiled executables are broken on Mac
Date: Thu, 30 Dec 2021 00:59:08 +0000
Message-ID: <151223.c1002830011@nixpkgs.nixlore.dev>
In-Reply-To: <151223@nixpkgs.nixlore.dev>
References: <151223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151223#issuecomment-1002830011
X-GitHub-Login: cherryblossom000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another workaround it to symlink the `libidris2_support.dylib` into `/usr/local/lib` (`ln -s /nix/store/3c286s013wsbb6f5mx3vpskfag8w6ql7-idris2-0.5.1/lib/libidris2_support.dylib /usr/local/lib/libidris2_support.dylib`). That way the `:exec` command in the REPL works as well.
