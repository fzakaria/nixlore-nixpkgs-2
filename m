From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] witness: 0.1.12 -> 0.1.13
Date: Mon, 24 Apr 2023 20:27:04 +0000
Message-ID: <227369.c1520783684@nixpkgs.nixlore.dev>
In-Reply-To: <227369@nixpkgs.nixlore.dev>
References: <227369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227369#issuecomment-1520783684
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

x86_64 darwin is the only one failing with `root_test.go:41: unexpected error: failed to create output file: open /tmp/outfile.txt: permission denied`

not sure why as I'd expect them all to fail
