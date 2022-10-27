From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grafana: add default value back to settings.server.socket
Date: Thu, 27 Oct 2022 17:11:39 +0000
Message-ID: <197987.c1293829439@nixpkgs.nixlore.dev>
In-Reply-To: <197987@nixpkgs.nixlore.dev>
References: <197987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197987#issuecomment-1293829439
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default place for sockets in NixOS is ``/run/$name/$name.sock``. Also if you use the socket in ``services.nginx.upstreams.<name>.servers`` then nginx will just crash on startup.
