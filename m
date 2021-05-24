From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/podman: Add docker socket support
Date: Mon, 24 May 2021 06:50:09 +0000
Message-ID: <123841.c846802989@nixpkgs.nixlore.dev>
In-Reply-To: <123841@nixpkgs.nixlore.dev>
References: <123841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123841#issuecomment-846802989
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


>  if the `networkSocket.server` `enum` option defaults to `null` so that `ghostunnel` needs to be explicitly selected, 

Done, but the default is unset rather than `null`. This has the same effect, but won't let people set `null`, because that is not a server.
