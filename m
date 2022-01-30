From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ups: run as non-root, add missing configuration files
Date: Sun, 30 Jan 2022 18:31:39 +0000
Message-ID: <157428.c1025202154@nixpkgs.nixlore.dev>
In-Reply-To: <157428@nixpkgs.nixlore.dev>
References: <157428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157428#issuecomment-1025202154
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll reopen for the 2.7.5 release... I realized this is broken because NUT does not allow overriding the PID path in 2.7.4 which makes running as a non-root user difficult.

Edit: `nut` releases infrequently, this would probably be best to resolve in 2.7.4 by setting the path at compile time (2.7.5 will allow runtime configuration).
