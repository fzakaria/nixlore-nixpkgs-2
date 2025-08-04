From: "jceb" <jceb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-upgrade service doesn't start
Date: Mon, 04 Aug 2025 10:44:26 +0000
Message-ID: <245522.c3150079061@nixpkgs.nixlore.dev>
In-Reply-To: <245522@nixpkgs.nixlore.dev>
References: <245522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245522#issuecomment-3150079061
X-GitHub-Login: jceb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't quite understand the interaction between the auto-upgrade job and the flake. I'm using a private git repository for my configuration. The input is outdated in a CI job outside of the nixos instance. On the nixos instance I set up a cronjob that pulls in the latest configuration on a daily basis and updates /etc/nixos with the contents of the repository.
I've set `autoUpgrade.flake = "path:.../path/to/my/repository/clone". This seems to work well. I might not need the sync between my repository clone and /etc/nixos anymore. If you have additional insights into to set update nixos with a private flake, I'd be happy to learn.
