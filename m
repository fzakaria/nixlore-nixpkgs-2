From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-monitored: init + nixos module
Date: Sun, 25 Dec 2022 19:04:54 +0000
Message-ID: <207108.r1229770160@nixpkgs.nixlore.dev>
In-Reply-To: <207108@nixpkgs.nixlore.dev>
References: <207108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207108#pullrequestreview-1229770160
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I don't see an easy way in https://github.com/ners/nix-monitored/blob/master/monitored.cc to bypass nom.
I have run into errors before which made nom crash and there needs to be an easy way to recover from that.
Ideally we would use path ordering for this and have multiple binaries in PATH. Then people can use ``which -a nix`` and choose the second entry to still change their nixos easily.
