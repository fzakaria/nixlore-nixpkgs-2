From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFC 140 migration plan
Date: Thu, 14 Dec 2023 00:20:35 +0000
Message-ID: <258650.c1854893118@nixpkgs.nixlore.dev>
In-Reply-To: <258650@nixpkgs.nixlore.dev>
References: <258650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258650#issuecomment-1854893118
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@blaggacao I think with the gradual transition enabled by approaches like https://github.com/NixOS/nixpkgs/pull/272395 that's totally a possibility. Once I get to running the automation, I'll do some quick grepping for `../..`, `update.sh` and `updateScript` to hopefully catch most. Those would then just be excluded from the automated migration and have to be fixed manually.
