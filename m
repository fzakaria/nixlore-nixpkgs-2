From: "ianthehenry" <ianthehenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-env -i python3 is different than nix-env -iA nixpkgs.python3
Date: Sun, 13 Jun 2021 16:24:57 +0000
Message-ID: <126036.c860237169@nixpkgs.nixlore.dev>
In-Reply-To: <126036@nixpkgs.nixlore.dev>
References: <126036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126036#issuecomment-860237169
X-GitHub-Login: ianthehenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh is there a well-known alternative to `nix-env -u`? I think that's the more-likely place that the lack of an explicit priority is going to bite people. (After looking into the solution some more, I agree this should not be fixed, but I'm still curious if there's conventional wisdom around package upgrades.)
