From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grim: patch for 32bit platforms
Date: Sat, 08 Oct 2022 12:58:24 +0000
Message-ID: <195080.c1272313424@nixpkgs.nixlore.dev>
In-Reply-To: <195080@nixpkgs.nixlore.dev>
References: <195080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195080#issuecomment-1272313424
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should also pass `NIX_CFLAGS_COMPILE = "-Wno-error";` so that future gcc versions won't break the build here.
Reason: -Werror is helpful for developers, useless for a 3rd party.
