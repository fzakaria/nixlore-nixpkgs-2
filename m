From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs manual packages miss autoload.
Date: Fri, 12 May 2023 04:00:03 +0000
Message-ID: <229386.c1545072772@nixpkgs.nixlore.dev>
In-Reply-To: <229386@nixpkgs.nixlore.dev>
References: <229386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229386#issuecomment-1545072772
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The fix is to replace `trivialBuild` with `elpaBuild` (or `melpaBuild`, which uses `elpaBuild` under the hood).

It is not a big deal to me to modify locally.

However, there is another question whether manual packages in nixpkgs should generate the autoloaded file by default or not?
