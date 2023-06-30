From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs.buildNpmPackage fails to build registry correctly
Date: Fri, 30 Jun 2023 11:12:40 +0000
Message-ID: <225586.c1614504676@nixpkgs.nixlore.dev>
In-Reply-To: <225586@nixpkgs.nixlore.dev>
References: <225586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225586#issuecomment-1614504676
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It is strange that I am getting frequent name resolution errors in the first place, though. I have noticed no problems with my network connection in any other context, and this issue is occurring on two very different devices (albeit on the same network). My DNS server has no failed requests for `registry.npmjs.org` in the query log.

It's because ureq seems to be a terrible library. Can you try with #240419?
