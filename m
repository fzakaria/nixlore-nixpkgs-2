From: "universenox" <universenox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncthing with fixed key sets wrong permissions on key file
Date: Sun, 18 Feb 2024 22:16:25 +0000
Message-ID: <244059.c1951462118@nixpkgs.nixlore.dev>
In-Reply-To: <244059@nixpkgs.nixlore.dev>
References: <244059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244059#issuecomment-1951462118
X-GitHub-Login: universenox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I encountered this as well. You need to provide the two syncthing nix config options `key` and `cert` else syncthing just attempts to generate its own (I think, from a quick glance at the syncthing code). I don't think it's desirable to have it overwritten.
