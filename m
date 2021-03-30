From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] input-fonts: update hash
Date: Tue, 30 Mar 2021 19:40:01 +0000
Message-ID: <118049.r624638047@nixpkgs.nixlore.dev>
In-Reply-To: <118049@nixpkgs.nixlore.dev>
References: <118049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118049#pullrequestreview-624638047
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

It seems that the hashes are wrong.
After downloading the zip file, I am getting:
``` console
$ nix-prefetch-url --type sha256 file:///alt/downloads/fonts/Input-Font.zip
[9.6 MiB DL]
path is '/nix/store/16vchkq1lfj27xynxxlr7ip2rw22k1mz-Input-Font.zip'
0pzk3sqm9l5130cn9q8zn1cvvwg7bxynv72nknci4ib4522p17vl
```
