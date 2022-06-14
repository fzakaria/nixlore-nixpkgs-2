From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_fetchurl_can=E2=80=98t_be_used_to_download_files_(like_the_?= =?utf-8?q?nix-index_database)_which_contain_hashes_in_the_closure_of_fetc?= =?utf-8?q?hurl?=
Date: Tue, 14 Jun 2022 17:29:00 +0000
Message-ID: <177660.c1155493637@nixpkgs.nixlore.dev>
In-Reply-To: <177660@nixpkgs.nixlore.dev>
References: <177660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177660#issuecomment-1155493637
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For debugging purposes I have inserted a `ls -lh $out` right before the `exit 0` in the fetchurl builder.sh. It prints:
`-rw-r--r-- 1 nixbld nixbld 43M Jun 14 17:23 /nix/store/5aaa60q677aflnin86qas5hgqp2mlbc0-index-x86_64-linux`

So the derivation is successful, but then Nix encounters an error? Especially since Nix doesn’t give the usual “builder failed” message. It just aborts.

But if this is a Nix bug, what does that have to do with a change in nixpkgs?
