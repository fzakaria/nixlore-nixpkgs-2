From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mindforger: remove use of deprecated QtWebKit
Date: Thu, 13 May 2021 21:05:33 +0000
Message-ID: <122476.c840834014@nixpkgs.nixlore.dev>
In-Reply-To: <122476@nixpkgs.nixlore.dev>
References: <122476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122476#issuecomment-840834014
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @SuperSandro2000 - not sure if splitting the arrays into multiple lines makes it more readable, is this more idiomatic ? Also - not sure if having `-r` on a separate line is equivalent to having it in one string ? 
> 
> @veprbl - yeah defo, once this lands in nixos I will submit upstream - ideally with someone giving this a go on a MacOS box before, as I don't have access to any.

It is less likely to cause merge conflicts and beginning with a line length of ~120 it should always be done to keep the lines readable on the GitHub web interface.

Also please upstream patches beforehand because the developer can give important feedback which we can't know about.
