From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtube-dl: 2020.11.01.1 -> 2020.11.12
Date: Sun, 15 Nov 2020 16:50:38 +0000
Message-ID: <103720.c727600388@nixpkgs.nixlore.dev>
In-Reply-To: <103720@nixpkgs.nixlore.dev>
References: <103720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103720#issuecomment-727600388
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This most likely happens in nixpkgs-review, because nix-shell exports PYTHONPATH. So if you run `unset PYTHONPATH` in the nix-shell before starting it, it should work in there, as well.
