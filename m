From: "JonathanReeve" <JonathanReeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setting locale to "eo" causes NixOS to fail to build, citing "unknown keysym 'left_double_quotation_mark'"
Date: Wed, 29 Jun 2022 19:36:53 +0000
Message-ID: <179607.c1170409367@nixpkgs.nixlore.dev>
In-Reply-To: <179607@nixpkgs.nixlore.dev>
References: <179607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179607#issuecomment-1170409367
X-GitHub-Login: JonathanReeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did a bit of digging into this, and it appears that if I unset `i18n.defaultLocale`, making it the default value instead, it builds fine. So it really doesn't like `defaultLocale = "eo";` or `defaultLocale = "eo.utf-8"`. I'll change the title of this issue to reflect that
