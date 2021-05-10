From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland: fix build on darwin
Date: Mon, 10 May 2021 19:57:19 +0000
Message-ID: <122475.c837241036@nixpkgs.nixlore.dev>
In-Reply-To: <122475@nixpkgs.nixlore.dev>
References: <122475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122475#issuecomment-837241036
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whoops! I did not consider that. 😅

I've also added a note about another upstream merge request which intends to fix this with a completely different mechanism. I'm not sure if we should swap in that patch (it does work for me) or keep this one. Argument for is that it's upstream supported, argument against is that it's a larger diff.
