From: "kili-ilo" <kili-ilo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixops doesn't build
Date: Thu, 04 Nov 2021 21:53:12 +0000
Message-ID: <138584.c961460187@nixpkgs.nixlore.dev>
In-Reply-To: <138584@nixpkgs.nixlore.dev>
References: <138584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138584#issuecomment-961460187
X-GitHub-Login: kili-ilo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jerith666 Thank you! Unfortunately, I get this error when I run that (even after running `nix-collect-garbage`):

`error: executing SQLite statement 'insert or replace into Cache(input, info, path, immutable, timestamp) values ('{"name":"source","type":"file","url":"https://github.com/NixOS/nixpkgs/archive/44c267f9542df775af23836b881ee0e6697467f4.tar.gz"}', '{"etag":"\"8a5a976a61b5d4b8cc460c95437f1a8f80fad6eefb33db5e420ba4e4bb2f60eb\"","url":"https://codeload.github.com/NixOS/nixpkgs/tar.gz/44c267f9542df775af23836b881ee0e6697467f4"}', '/nix/store/ggzflbykwq4ypawyrlr23fb885ndxfwx-source', 0, 1636062556)': attempt to write a readonly database (in '/Users/jan/.cache/nix/fetcher-cache-v1.sqlite')`

This is probably a Nix noob problem, but do you have any tips?
