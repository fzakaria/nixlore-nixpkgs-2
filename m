From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fluxcd 0.16.2 broken
Date: Tue, 24 Aug 2021 13:50:05 +0000
Message-ID: <135539.c904660237@nixpkgs.nixlore.dev>
In-Reply-To: <135539@nixpkgs.nixlore.dev>
References: <135539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135539#issuecomment-904660237
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shmish111  I think that the updater bot didn't update the hash for the manifests, and we are using the cached old version:
https://github.com/NixOS/nixpkgs/blob/4ed3374da7216de997078869c695858846f3bc61/pkgs/applications/networking/cluster/fluxcd/default.nix#L6-L10

I'll try to take a look later
