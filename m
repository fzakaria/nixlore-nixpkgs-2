From: "khrj" <khrj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] insomnia: 2022.1.1 -> 2022.3.0, use appimage instead of deb
Date: Sat, 04 Jun 2022 04:35:22 +0000
Message-ID: <176125.c1146530122@nixpkgs.nixlore.dev>
In-Reply-To: <176125@nixpkgs.nixlore.dev>
References: <176125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176125#issuecomment-1146530122
X-GitHub-Login: khrj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(@MagicRB I assume by bigger you mean more storage space taken as opposed to the complexity of the derivation code)

I believe this is because it's bundling all of the libraries in one derivation instead of using separate derivations for each - which is not ideal, but unless someone can fix the deb derivation (which would be great, it's probably just missing a library), it's better larger than broken
