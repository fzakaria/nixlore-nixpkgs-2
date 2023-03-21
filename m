From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/hidpi: Harmonise default with documented recommendations
Date: Tue, 21 Mar 2023 09:08:11 +0000
Message-ID: <194594.c1477487535@nixpkgs.nixlore.dev>
In-Reply-To: <194594@nixpkgs.nixlore.dev>
References: <194594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194594#issuecomment-1477487535
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RaitoBezarius 
> The fix is being cooked https://github.com/NixOS/nixpkgs/pull/222236 here.

WRT font rendering issues reported here, #222236 is not a fix.  It just renames the option.

I guess changing the default value of `fonts.fontconfig.antialias` causes this issue.  Users affected by this can try to enable antialias.
