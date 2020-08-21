From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sommelier: init at 2020-08-10-be4e16f
Date: Fri, 21 Aug 2020 09:02:02 +0000
Message-ID: <95874.c678129068@nixpkgs.nixlore.dev>
In-Reply-To: <95874@nixpkgs.nixlore.dev>
References: <95874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95874#issuecomment-678129068
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@colemickens I found out about spectrum-os when packaging sommelier and from what I was reading from @alyssais posts on mailing list it looks like absolutely awesome project. I still need a bit more research (reading of @alyssais weekly updates), whether it aligns with what I want to accomplish and I might join to contribute.

@alyssais I was testing it, and it works, but I think I had issue when running in master mode, it needed to have wayland device. I worked around this by overriding it to NULL. Also Google has updated sources to use stable xdg shell now, so it does not need patches anymore. I would also prefer for nixpkgs to package sommelier from "official" source.
