From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: php-fileinfo-8.1.14 fails to build
Date: Mon, 09 Jan 2023 11:57:42 +0000
Message-ID: <200864.c1375516930@nixpkgs.nixlore.dev>
In-Reply-To: <200864@nixpkgs.nixlore.dev>
References: <200864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200864#issuecomment-1375516930
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I just pulled the same commit and I can build it fine. However I'm using a bit older version of nix (because I don't like change and I've experienced bugs with newer versions). So I don't use flakes either, however I (in a logical way) don't see how it would affect the ability to build this package though... I guess the building bits should be the same regardless.

I'm very much out of ideas why you can't build this... while I can... and hydra can... Something must differ somewhere.
