From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: restic: calling /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-go-1.15.1 and panics
Date: Sat, 12 Sep 2020 11:08:04 +0000
Message-ID: <97810.c691471001@nixpkgs.nixlore.dev>
In-Reply-To: <97810@nixpkgs.nixlore.dev>
References: <97810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97810#issuecomment-691471001
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is intended to avoid store path references and add go as a runtime dependencies to every go package. This should not break anything in this case - also here the actual error is a closed connections from the looks of it. If you really want the original go paths than you can override `fixupPhase` for this package but this is really only cosmetics.
