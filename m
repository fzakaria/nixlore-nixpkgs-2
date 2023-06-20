From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `syncthing-init` broke suddenly because failure to connect to 127.0.0.1:8483
Date: Tue, 20 Jun 2023 20:13:29 +0000
Message-ID: <232679.c1599436421@nixpkgs.nixlore.dev>
In-Reply-To: <232679@nixpkgs.nixlore.dev>
References: <232679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232679#issuecomment-1599436421
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agreed it's not ideal, but the HM module has no easy way to configure the ports and I'd rather do this than hardcode the default ports myself.

What do you think of changing `syncthing-init.wantedBy` to `syncthing.service` instead of `multi-user.target`?
