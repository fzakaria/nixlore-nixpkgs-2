From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Create NixOS release criterias
Date: Fri, 02 Oct 2020 11:45:32 +0000
Message-ID: <99334.c702687904@nixpkgs.nixlore.dev>
In-Reply-To: <99334@nixpkgs.nixlore.dev>
References: <99334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99334#issuecomment-702687904
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess one important criterium should be the tracking of increasing closure bloat early in the release branch-off. As it has been a matter of contention recently. https://github.com/NixOS/nixpkgs/issues/98094

I would suggest tracking the size increase of the installer image; but in this specific case that wouldn't suffice as this specific issue doesn't cause closure bloat for NixOS, but only for users of nix in standalone mode.
