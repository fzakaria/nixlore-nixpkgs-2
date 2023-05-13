From: "matthewpi" <matthewpi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mutagen, mutagen-compose: 0.17.1 (fix CVE)
Date: Sat, 13 May 2023 05:04:20 +0000
Message-ID: <231592.r1425324287@nixpkgs.nixlore.dev>
In-Reply-To: <231592@nixpkgs.nixlore.dev>
References: <231592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231592#pullrequestreview-1425324287
X-GitHub-Login: matthewpi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

https://github.com/NixOS/nixpkgs/pull/219554

Built binaries will not work without the additional build flags.

`mutagen` requires the `mutagencli` build flag, optionally the `mutagensspl` flag like I added to mutagen-compose. ref; <https://github.com/mutagen-io/mutagen/blob/master/cmd/mutagen/tagcheck.go#L1>
<https://github.com/mutagen-io/mutagen/blob/master/cmd/mutagen/main_nosspl.go#L1>
