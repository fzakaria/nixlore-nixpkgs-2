From: "jslight90" <jslight90@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/drbd: fix syntax for etc config file and systemd service
Date: Fri, 15 Jan 2021 20:24:57 +0000
Message-ID: <109406.c761179403@nixpkgs.nixlore.dev>
In-Reply-To: <109406@nixpkgs.nixlore.dev>
References: <109406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109406#issuecomment-761179403
X-GitHub-Login: jslight90
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like there are more things broken with this than I first thought.  The systemd service is not configured correctly and calls the `ExecStop` command immediately after running the start script.
