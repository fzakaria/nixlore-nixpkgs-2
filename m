From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] git-mediate: enable Hydra build again
Date: Tue, 03 Nov 2020 01:59:36 +0000
Message-ID: <102491.r522149785@nixpkgs.nixlore.dev>
In-Reply-To: <102491@nixpkgs.nixlore.dev>
References: <102491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102491#pullrequestreview-522149785
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

@KaiHa Thanks for following up on this, this looks good.

@roberth We don't actually re-run the hackage update script on the release branches, but instead just manually edit the hackage-packages.nix file.  (However, we do try to add things to the `configuration-hackage2nix.nix` file so that if the hackage-packages.nix file were to be regenerated, it would be regenerated correctly.)

Reviewed-by: cdepillabout <cdepillabout@users.noreply.github.com>
