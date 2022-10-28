From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vdirsyncer: fix description
Date: Fri, 28 Oct 2022 15:07:26 +0000
Message-ID: <198247.c1295114251@nixpkgs.nixlore.dev>
In-Reply-To: <198247@nixpkgs.nixlore.dev>
References: <198247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198247#issuecomment-1295114251
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bit late to the party but

> whether we should merge them

would say no. `literalMD` is meant to eventually replace `literalDocBook`, and `mdDoc` itself should go away entirely. merging them would make that future refactoring a lot harder. adding a schema check to the manual build that catches these (how did the xslt not catch that?) seems like the better option
