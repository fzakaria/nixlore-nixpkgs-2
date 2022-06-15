From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_fetchurl_can=E2=80=98t_be_used_to_download_files_(like_the_?= =?utf-8?q?nix-index_database)_which_contain_hashes_in_the_closure_of_fetc?= =?utf-8?q?hurl?=
Date: Wed, 15 Jun 2022 14:08:45 +0000
Message-ID: <177660.c1156523134@nixpkgs.nixlore.dev>
In-Reply-To: <177660@nixpkgs.nixlore.dev>
References: <177660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177660#issuecomment-1156523134
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thx thufschmitt!

The problem is, that that will break my usage of nix-prefetch-url.

It appears I can use pkgsStatic.busybox to do the download without pulling in any inputs with a hash in the database.
