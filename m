From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clojupyter: init at 0.3.2
Date: Thu, 22 Jul 2021 23:20:19 +0000
Message-ID: <103560.c885298295@nixpkgs.nixlore.dev>
In-Reply-To: <103560@nixpkgs.nixlore.dev>
References: <103560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103560#issuecomment-885298295
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's strange, because if you look into result, there shouldn't be a jar file any more, but unpacked .class files.

You're right, I was just guessing. It is unpacked `.class` files.

I ran it on two machines and got seemingly nondeterministic output. There are about 20k files in the result and differences in 195 of them (diff output: [diff.log](https://github.com/NixOS/nixpkgs/files/6865675/diff.log)).

I'll try playing with the `deps.nix` next...
