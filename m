From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [20.03] go: 1.13.12 -> 1.13.15, 1.14.4 -> 1.14.8
Date: Thu, 10 Sep 2020 08:23:10 +0000
Message-ID: <97566.c690076513@nixpkgs.nixlore.dev>
In-Reply-To: <97566@nixpkgs.nixlore.dev>
References: <97566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97566#issuecomment-690076513
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The commits shouldn't be squashed.

For go 1.14 cherry pick:
1.14.4 -> 1.14.5 af1b0c92ad1cebd1816a0edac5489a91c6a6dc7c
1.14.5 -> 1.14.6 4c99c5543ca2dabd6efe136f2e3ccdb95ee9156b
1.14.6 -> 1.14.7 792f562ad546735c0b4ccea6b06813da03eb9c8e
1.14.7 -> 1.14.8 eef56567c4808729d918384ff671a88c8dba0630


For go 1.13:
1.13.12 -> 1.13.13 ea3d6dddd8b5be2540c5704764b8256208278d53
1.13.13 -> 1.13.14 9cbf74bb7beba69bfafb166fb6eac382795f3432
1.13.14 -> 1.13.15 1a83aa1190b6b67be0c777ba521428fd1305197d

See https://github.com/NixOS/nixpkgs/pull/90217 as an example.
