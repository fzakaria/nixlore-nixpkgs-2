From: "pvgoran" <pvgoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Please restore versioned ArangoDB package(s)
Date: Wed, 13 Sep 2023 03:04:37 +0000
Message-ID: <254866.c1716872120@nixpkgs.nixlore.dev>
In-Reply-To: <254866@nixpkgs.nixlore.dev>
References: <254866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254866#issuecomment-1716872120
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I suppose we could make an alias to the current version but I can't commit to maintaining multiple versions.

An alias would resolve my main concern here.

(Although technically it ought to be the other way around: `arangodb_3_9` being a primary attribute defined in `arangodb/default.nix`, and `arangodb` being an alias to `arangodb_3_9`. So that it would be impossible to forget updating a version in `all-packages.nix` when updating it in `arangodb/default.nix`.)

_[edited to fix improper markup and replace it with Markdown]_
