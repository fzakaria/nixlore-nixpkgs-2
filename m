From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noto-fonts: 20201206-phase3 -> 23.4.1
Date: Sat, 17 Jun 2023 19:28:49 +0000
Message-ID: <211672.c1595840912@nixpkgs.nixlore.dev>
In-Reply-To: <211672@nixpkgs.nixlore.dev>
References: <211672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211672#issuecomment-1595840912
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it would be a good idea to package the non-variable versions even if they're not default for the long tail of software that doesn't support them and might not for a long time. libass is another example with no real alternative. "Just switch LaTeX version", while maybe a good idea for other reasons, is awkward advice to follow for the sake of a single font.
