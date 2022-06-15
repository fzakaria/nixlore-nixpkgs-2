From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] m4: build offline documentation
Date: Wed, 15 Jun 2022 15:22:54 +0000
Message-ID: <172225.c1156611610@nixpkgs.nixlore.dev>
In-Reply-To: <172225@nixpkgs.nixlore.dev>
References: <172225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172225#issuecomment-1156611610
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

completely understandable.
If there are failures for other platforms, I think this is a little too deep in the stack to ignore. We will probably have to add an if statement to not implement the change for the platforms that don't work.
