From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Newly introduced YAML formatter does not allow hexadecimal escapes (or other escapes) in strings
Date: Sun, 06 Sep 2020 22:28:57 +0000
Message-ID: <97310.c687919449@nixpkgs.nixlore.dev>
In-Reply-To: <97310@nixpkgs.nixlore.dev>
References: <97310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97310#issuecomment-687919449
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`lib.hexByte` would work anywhere in Nix, independent of the generator.

Nix also doesn't have a way to escape unicode with some `\u`, so you can again just insert the unicode character literally.
