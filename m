From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: validate kresd extraConfig syntax at build time
Date: Sun, 23 May 2021 16:40:40 +0000
Message-ID: <124155.c846591229@nixpkgs.nixlore.dev>
In-Reply-To: <124155@nixpkgs.nixlore.dev>
References: <124155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124155#issuecomment-846591229
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, that's quite advanced.  Better support for big policies is also being prepared, but both projects are really big and thus uncertain when they'll land.

Perhaps I can come with some experimental `luacheck` config soon.  We're already using something in CI on the inner lua files (e.g. modules).
