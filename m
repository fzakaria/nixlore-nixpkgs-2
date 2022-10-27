From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grafana: add default value back to settings.server.socket
Date: Thu, 27 Oct 2022 07:55:22 +0000
Message-ID: <197987.c1293135834@nixpkgs.nixlore.dev>
In-Reply-To: <197987@nixpkgs.nixlore.dev>
References: <197987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197987#issuecomment-1293135834
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason I have removed the default value was because Grafana default for `server.socket1 is `/tmp/grafana.sock`, which I think is not particularly useful, so I felt that by removing the default value outright I give the user a need to choose.

That said, I don't know much about sockets and I don't feel strongly about that default, so LGTM.
