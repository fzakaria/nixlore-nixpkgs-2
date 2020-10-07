From: "ericdallo" <ericdallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Should dart and cache be made available when installing Flutter?
Date: Wed, 07 Oct 2020 20:28:31 +0000
Message-ID: <98405.c705176015@nixpkgs.nixlore.dev>
In-Reply-To: <98405@nixpkgs.nixlore.dev>
References: <98405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98405#issuecomment-705176015
X-GitHub-Login: ericdallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@storvik thanks :)
We still need to get the PR merged but for my experience, after the there merge take some days to be available to unstable channel.
What I do for instantly use a derivation from master is add [this overlay](https://github.com/ericdallo/dotfiles/blob/master/nix/configurations/overlays.nix#L4), then I can use it [this way](https://github.com/ericdallo/dotfiles/blob/8f4d303deacbfada0347e4646e90ddf0e0f1e8a2/nix/configurations/desktop.nix#L30)
