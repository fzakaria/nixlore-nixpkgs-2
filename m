From: "ryanswrt" <ryanswrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DVC 2.10.2 unpinned dependencies causes issues with file imports
Date: Fri, 03 Jun 2022 04:12:38 +0000
Message-ID: <175885.c1145567570@nixpkgs.nixlore.dev>
In-Reply-To: <175885@nixpkgs.nixlore.dev>
References: <175885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175885#issuecomment-1145567570
X-GitHub-Login: ryanswrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it works; thanks - btw there's another issue - for the google cloud storage to work gcfs is needed as a dep like I have here https://github.com/TheAncientGoat/nixpkgs/commit/1f035bf9afd55493a2c4e46caab78131ccbfb7b2 ; shall I make an issue for that as well?
