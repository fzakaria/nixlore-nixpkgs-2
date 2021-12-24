From: "illegalprime" <illegalprime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: allowUnfree must be set in BOTH config.nix and configuration.nix when adding pinned unfree systemPackages
Date: Fri, 24 Dec 2021 03:22:55 +0000
Message-ID: <151860.c1000630354@nixpkgs.nixlore.dev>
In-Reply-To: <151860@nixpkgs.nixlore.dev>
References: <151860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151860#issuecomment-1000630354
X-GitHub-Login: illegalprime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Artturin that isn't the issue, inheriting the config doesn't affect it. I'm saying it depends on a config existing in `~/.config/nixpkgs/config.nix`
