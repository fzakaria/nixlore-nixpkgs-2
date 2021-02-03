From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] checkinstall: mark as insecure
Date: Wed, 03 Feb 2021 04:32:22 +0000
Message-ID: <111672.c772218661@nixpkgs.nixlore.dev>
In-Reply-To: <111672@nixpkgs.nixlore.dev>
References: <111672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111672#issuecomment-772218661
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda: This was used in creating various distribution packages for Nix, but [those jobs](https://hydra.nixos.org/build/67716273) no longer exist. I also used this for generating APT/Yum repositories in a few projects but since distributions tend to remove old metadata from even their mirror sites, things tend to break after a while. I'd probably check whether `debBuild` still works and decide based on that whether people *might* be using it :see_no_evil:
