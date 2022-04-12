From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/generators: uninline recursion depth tracking
Date: Tue, 12 Apr 2022 09:40:13 +0000
Message-ID: <168327.c1096456551@nixpkgs.nixlore.dev>
In-Reply-To: <168327@nixpkgs.nixlore.dev>
References: <168327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168327#issuecomment-1096456551
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The same can also happen with `__pretty` and any other "magic" type that gets added later. I'm not sure trying to special case these is worth it.
