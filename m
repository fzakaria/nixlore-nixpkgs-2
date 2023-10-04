From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] `lib.fileset.trace`, `lib.fileset.traceVal`: init
Date: Wed, 04 Oct 2023 14:34:50 +0000
Message-ID: <256417.c1747006299@nixpkgs.nixlore.dev>
In-Reply-To: <256417@nixpkgs.nixlore.dev>
References: <256417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256417#issuecomment-1747006299
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth Oh good catch, I didn't think of the interaction after https://github.com/NixOS/nixpkgs/pull/257351, it indeed didn't work at all and needed to be fixed! That's done now, diff [here](https://github.com/NixOS/nixpkgs/compare/53c053be347989bff8c08769f08561ced200b21f..5b4e53a30074a98621681142b4698f7c45ebc716) (this one GitHub also links to)
