From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kwallet is not unlocked with SDDM
Date: Sat, 05 Dec 2020 03:58:25 +0000
Message-ID: <101904.c739118971@nixpkgs.nixlore.dev>
In-Reply-To: <101904@nixpkgs.nixlore.dev>
References: <101904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101904#issuecomment-739118971
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's possible this may be fixed with #101369 (backport #102347 ) because IIRC before the changes there sddm didn't the same qt version as the other plasma packages...

They didn't use different Qt versions before the branch-off, but this has been broken much much longer than that.
