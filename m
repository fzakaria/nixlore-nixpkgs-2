From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.gdtoolkit: Use lark_0_8_0 (split from python3Packages.lark) and enable tests
Date: Tue, 14 Feb 2023 18:05:07 +0000
Message-ID: <216329.c1430162684@nixpkgs.nixlore.dev>
In-Reply-To: <216329@nixpkgs.nixlore.dev>
References: <216329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216329#issuecomment-1430162684
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh OK, so should we downgrade `lark` to `0.8.0` (or perhaps `0.8.9` if that works with gdtoolkit)?
As mentioned, gdtoolkit is definitely broken with newer lark versions.
Are there any alternatives?
