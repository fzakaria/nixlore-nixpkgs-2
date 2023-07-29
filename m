From: "tnichols217" <tnichols217@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: davinci-resolve: > curl: (3) URL rejected: Malformed input to a URL function
Date: Sat, 29 Jul 2023 17:05:07 +0000
Message-ID: <242091.c1656790693@nixpkgs.nixlore.dev>
In-Reply-To: <242091@nixpkgs.nixlore.dev>
References: <242091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242091#issuecomment-1656790693
X-GitHub-Login: tnichols217
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested @jshcmpbll 's patch to the package, and it wasnt working for me. I found out that the Host for the second curl request to blackmagic's download site was mismatched, so I updated the host to their new site and also updated the street address to the actual location of the nix non-profit (found on the KVK's business lookup). I've tested on all (3) my machines and it builds successfully so if anyone else here would like to try, that would be great.

Heres the PR: #246074
And my fork is at `github:tnichols217/nixpkgs`#davinci-resolve
