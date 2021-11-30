From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx: Invalid `SystemCallFilter`
Date: Tue, 30 Nov 2021 14:56:03 +0000
Message-ID: <148009.c982713314@nixpkgs.nixlore.dev>
In-Reply-To: <148009@nixpkgs.nixlore.dev>
References: <148009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148009#issuecomment-982713314
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hm. It would probably be from some library. Maybe openssl? But now I can't reproduce it either, weird.

Maybe we can just revert c408cd921f8681df1eb813a8692ed740dacfe2d4

`nixosTests.nginx-variants.tengine` seems to fail on master anyways.
