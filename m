From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Except from https://tip.golang.org/doc/go1.17
Date: Mon, 31 Jan 2022 02:38:21 +0000
Message-ID: <144667.c1025325845@nixpkgs.nixlore.dev>
In-Reply-To: <144667@nixpkgs.nixlore.dev>
References: <144667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144667#issuecomment-1025325845
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not planning to fixing every `vendorSha` first before the final PR when the default gets changed but if we can get it down to 50-100 hashes it'll make it easier to test and also avoid conflicts with other PRs.

Should be under 100 now but I'll keep going until there is only a few left (basically just stuff that should stay in sync with the default `go` or causes a few rebuilds) as I've found some with broken vendoring on 1.17 and it's easier to address that first so the final PR is fairly simple.
