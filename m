From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] gnuradio: various updates
Date: Sat, 23 Oct 2021 18:52:30 +0000
Message-ID: <142557.c950196774@nixpkgs.nixlore.dev>
In-Reply-To: <142557@nixpkgs.nixlore.dev>
References: <142557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142557#issuecomment-950196774
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I get a lot of failures on nixos x86_64 along the lines of:

Thanks for the report, I added thrift to the inputs of the plugins and that fixed it.
