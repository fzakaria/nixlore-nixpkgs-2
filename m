From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: channel nixos-20.03 not advancing
Date: Fri, 05 Jun 2020 16:47:22 +0000
Message-ID: <89460.c639623741@nixpkgs.nixlore.dev>
In-Reply-To: <89460@nixpkgs.nixlore.dev>
References: <89460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89460#issuecomment-639623741
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  Might be related to #89305, but that is just a wild guess.

Just for the record, the Hydra package in `nixpkgs` is not related to those kinds of issues. The jobs that have to pass to advance the channel are listed in `nixos/release-combined.nix`.
