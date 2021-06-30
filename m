From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/options: Warn about options without type
Date: Wed, 30 Jun 2021 02:02:06 +0000
Message-ID: <127066.c871040380@nixpkgs.nixlore.dev>
In-Reply-To: <127066@nixpkgs.nixlore.dev>
References: <127066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127066#issuecomment-871040380
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To prevent options without a type for all options, not just ones rendered in documentation, you should add the warning here instead: https://github.com/NixOS/nixpkgs/blob/a3274dca8852385469d0b89a1661a0e52ccbd0ff/lib/modules.nix#L685
