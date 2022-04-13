From: "LutzCle" <LutzCle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor-browser-bundle-bin: Wayland support
Date: Wed, 13 Apr 2022 10:20:45 +0000
Message-ID: <168421.c1097873108@nixpkgs.nixlore.dev>
In-Reply-To: <168421@nixpkgs.nixlore.dev>
References: <168421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168421#issuecomment-1097873108
X-GitHub-Login: LutzCle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Artturin MOZ_ENABLE_WAYLAND doesn't work in the current setup, because the `env -i` removes all environment variables set by the user. However, I get your point, the variables should just be passed through instead of force-enabling them.

Would you be as kind as to reopen the PR, so that I can revise the commit?
