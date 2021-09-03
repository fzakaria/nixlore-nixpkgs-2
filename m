From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab: 14.1.2 -> 14.2.1
Date: Fri, 03 Sep 2021 08:43:53 +0000
Message-ID: <135811.c912369600@nixpkgs.nixlore.dev>
In-Reply-To: <135811@nixpkgs.nixlore.dev>
References: <135811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135811#issuecomment-912369600
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have just the hack for you…

Add this to your gitaly `postInstall`:
```
mv $out/bin/gitaly-git2go $out/bin/gitaly-git2go-
```
