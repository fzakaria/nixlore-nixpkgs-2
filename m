From: "pvgoran" <pvgoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Please restore versioned ArangoDB package(s)
Date: Wed, 13 Sep 2023 20:26:25 +0000
Message-ID: <254866.c1718271544@nixpkgs.nixlore.dev>
In-Reply-To: <254866@nixpkgs.nixlore.dev>
References: <254866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254866#issuecomment-1718271544
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does #255012 address your problem @pvgoran ?

Yes, it definitely does.

(However, I think it would be more clear and reliable if `arangodb/default.nix` returned an attribute set like `{ arangodb_3_10 = ...; }` instead of just returning a package, similarly to how it worked before 45dd4a1. Additionally, if `version` is in a separate variable, then `sha256` should probably be in a separate variable, too. I can try to prepare my own version of this commit, if it will make things easier for you.)
