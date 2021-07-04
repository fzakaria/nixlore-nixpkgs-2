From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/borgbackup: Borgbackup retry
Date: Sun, 04 Jul 2021 13:20:42 +0000
Message-ID: <99196.c873589473@nixpkgs.nixlore.dev>
In-Reply-To: <99196@nixpkgs.nixlore.dev>
References: <99196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99196#issuecomment-873589473
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda, why? That sounds like a worse version of using the appropriate systemd features? Systemd knows whether or not the unit ran successfully so it doesn't require any superfluous checking of the remote repository.
