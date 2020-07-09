From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.gnome-tetravex: 3.36.3 -> 3.36.4
Date: Thu, 09 Jul 2020 22:35:20 +0000
Message-ID: <92766.c656383579@nixpkgs.nixlore.dev>
In-Reply-To: <92766@nixpkgs.nixlore.dev>
References: <92766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92766#issuecomment-656383579
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The missing icon can be caused by not having icon theme installed. We have decided to install icon themes impurely since shipping a fallback icon theme would bloat the closure size too much, especially when user prefers a different icon theme, and different icon themes are mostly interchangeable. See also https://github.com/NixOS/nixpkgs/pull/43150#issuecomment-450056204
