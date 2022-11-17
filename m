From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wlroots_0_16: init at 0.16
Date: Thu, 17 Nov 2022 01:31:27 +0000
Message-ID: <201453.c1317927328@nixpkgs.nixlore.dev>
In-Reply-To: <201453@nixpkgs.nixlore.dev>
References: <201453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201453#issuecomment-1317927328
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please use a dedicated commit for merging/de-duplicating the code though (i.e. one for that and one for wlroots 0.16)

The problem with that approach is that even if we decide to revert the deduple commit, things would still break due to 0.16, so in this case it's really a case of all or nothing.

In principle I fully agree with you though.
