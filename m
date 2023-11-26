From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ssh: add variant to not set ForwardX11
Date: Sun, 26 Nov 2023 22:50:49 +0000
Message-ID: <253147.c1826927578@nixpkgs.nixlore.dev>
In-Reply-To: <253147@nixpkgs.nixlore.dev>
References: <253147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253147#issuecomment-1826927578
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What’s the scenario you have that wants this? A `ForwardX11` in `extraConfig` that cannot easily be removed?

Change does seem reasonable, though. Not blocking this change, but longer-term probably this module should change to use generic `settings` like `services.openssh` does.
