From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/mastodon: not working 'tootctl media remove' in cron
Date: Mon, 15 Mar 2021 15:55:50 +0000
Message-ID: <116418.c799532817@nixpkgs.nixlore.dev>
In-Reply-To: <116418@nixpkgs.nixlore.dev>
References: <116418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116418#issuecomment-799532817
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**If** you're using `cron` I would *always* recommend specifying the full executable path (`${pkgs.toot}/bin/tootctl`, or whatever)... but as @erictapen suggested you should be using a `systemd` unit instead.
