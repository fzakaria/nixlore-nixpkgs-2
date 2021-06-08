From: "vojta001" <vojta001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add a Nice priority level to Restic.nix
Date: Tue, 08 Jun 2021 06:43:21 +0000
Message-ID: <126096.c856497471@nixpkgs.nixlore.dev>
In-Reply-To: <126096@nixpkgs.nixlore.dev>
References: <126096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126096#issuecomment-856497471
X-GitHub-Login: vojta001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't you use `systemd.services.restic-backups-<name>.serviceConfig.CPUSchedulingPriority=<priority>`?
