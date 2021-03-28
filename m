From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] locate.nix: write /etc/updatedb.conf
Date: Sun, 28 Mar 2021 18:03:40 +0000
Message-ID: <117890.r622768647@nixpkgs.nixlore.dev>
In-Reply-To: <117890@nixpkgs.nixlore.dev>
References: <117890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117890#pullrequestreview-622768647
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps the `environment` defined in the systemd service should be removed in favor of the `updatedb.conf` file?
