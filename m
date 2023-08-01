From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: mostly noop: refer to `src.name` or similar in `sourceRoot` where appropriate
Date: Tue, 01 Aug 2023 20:32:14 +0000
Message-ID: <245388.c1661049531@nixpkgs.nixlore.dev>
In-Reply-To: <245388@nixpkgs.nixlore.dev>
References: <245388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245388#issuecomment-1661049531
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just checked the changes and many `rec` are added where `finalAttrs` pattern could be used. Don't you think it would be better to use directly `finalAttrs` instead?

I did use `finalAttrs` in the expression that used them already, I was trying to do the minimal change...
