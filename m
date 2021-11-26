From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Channels advancing ahead of cache availability
Date: Fri, 26 Nov 2021 22:02:31 +0000
Message-ID: <147320.c980449841@nixpkgs.nixlore.dev>
In-Reply-To: <147320@nixpkgs.nixlore.dev>
References: <147320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147320#issuecomment-980449841
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To re-iterate, this was just a mistake on my part. I saw a few CI jobs taking a long time right around channel advancement.

It turns out, there were just packages to build for `nixpkgs-wayland`, and I suspect my runners got scheduled on slow hosts.

Just poor form on my part, if I'd posted logs to go with this issue in the first place I'd have noticed that it wasn't the same issue.
