From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gamescope: 3.12.3 -> 3.12.5
Date: Fri, 15 Sep 2023 16:32:15 +0000
Message-ID: <255293.c1721552757@nixpkgs.nixlore.dev>
In-Reply-To: <255293@nixpkgs.nixlore.dev>
References: <255293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255293#issuecomment-1721552757
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~It kind of seems like vkbasalt installs the 64 bit layer automatically, so maybe this is another build-ish issue that should be addressed upstream in gamescope. Since I don't see anything other than the binary in our `$out` right now.~~

Actually, it seems like:
1. there's two store outs, one of which does seem to include the `share/` dir
2. since I'm not installing it with home-manager, I think it's not appearing via whatever mechanism is used for it (in my case, the way mangohud/vkbasalt seem to surface) ?
