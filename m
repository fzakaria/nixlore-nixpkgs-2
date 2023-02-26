From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages_6_2.nvidia_x11: disable ibt
Date: Sun, 26 Feb 2023 00:45:17 +0000
Message-ID: <217718.c1445237123@nixpkgs.nixlore.dev>
In-Reply-To: <217718@nixpkgs.nixlore.dev>
References: <217718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217718#issuecomment-1445237123
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks. So I think I'll just wait for it to reach unstable. So I'll just have to wait for some time and it'll be fixed when upgrading/updating nixos, right?

Another option is to just reference the commit as input. And it will work, but cache won't be guaranteed.

And yes, it will be fixed automatically once it reaches unstable and you update your system. (It might take a week though.)
