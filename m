From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.09] python3Packages.localzone: 0.9.6 -> 0.9.7
Date: Tue, 06 Oct 2020 19:03:14 +0000
Message-ID: <99889.c704490382@nixpkgs.nixlore.dev>
In-Reply-To: <99889@nixpkgs.nixlore.dev>
References: <99889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99889#issuecomment-704490382
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also had to backport #99571 as ape was failing

```
https://github.com/NixOS/nixpkgs/pull/99889
1 package failed to build:
ape

4 packages built:
lexicon python27Packages.localzone python37Packages.localzone python38Packages.localzone
```
