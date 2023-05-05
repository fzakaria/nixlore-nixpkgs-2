From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bootspec: Fix cross for nixos-system systemBuilder
Date: Fri, 05 May 2023 13:52:34 +0000
Message-ID: <230027.c1536295204@nixpkgs.nixlore.dev>
In-Reply-To: <230027@nixpkgs.nixlore.dev>
References: <230027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230027#issuecomment-1536295204
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! I'm not well-versed with cross in Nixpkgs, so I totally missed this!

Do you know if we'd need to do a similar thing for the CUE validation (disabled by default)? I think it will also run at build time....

(To test this, you'd just need to add `boot.bootspec.enableValidation = true;` to the config)
