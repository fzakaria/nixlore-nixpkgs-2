From: "sorpaas" <sorpaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Steam] Dota fails to launch after Jan 31 update
Date: Mon, 21 Mar 2022 16:39:40 +0000
Message-ID: <157614.c1074137094@nixpkgs.nixlore.dev>
In-Reply-To: <157614@nixpkgs.nixlore.dev>
References: <157614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157614#issuecomment-1074137094
X-GitHub-Login: sorpaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We would need data. But my guess is that the difference would be minimal. I would almost be in favor of just wrapping steam into a script which launches flatpak

I really hope we don't end up removing FHS Steam.

There are still a lot of edge cases where FHS Steam works much better than Flatpak Steam, simply because the former can be declarative customized via `extraPkgs`. For example, at this moment, Rimworld cannot display Chinese fonts on Flatpak Steam, even using ugly fixes mentioned in Arch wiki or https://github.com/NixOS/nixpkgs/issues/119433. Problems like this do not exist on FHS Steam.
