From: "joedevivo" <joedevivo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ErlangR24: init at 24.0
Date: Fri, 14 May 2021 17:24:35 +0000
Message-ID: <122723.c841391460@nixpkgs.nixlore.dev>
In-Reply-To: <122723@nixpkgs.nixlore.dev>
References: <122723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122723#issuecomment-841391460
X-GitHub-Login: joedevivo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada it turns out that nix-darwin is setting nix.conf's `cores=0` if I don't specify an option, but nix itself defaults to `cores=1`. I'm going to try lowering my core count a few different times to see what I can get away with. What I don't understand is how I can build with `-j12` if I'm building with `asdf` from the same erlang source.
