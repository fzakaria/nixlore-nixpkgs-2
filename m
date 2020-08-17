From: "meck" <meck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission: apply RFC0042 and harden the service
Date: Mon, 17 Aug 2020 11:52:29 +0000
Message-ID: <92106.c674835907@nixpkgs.nixlore.dev>
In-Reply-To: <92106@nixpkgs.nixlore.dev>
References: <92106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92106#issuecomment-674835907
X-GitHub-Login: meck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good idea but i don't think it works for my setup as i move transmission to a separate network namespace with its own connection and `/etc/resolv.conf` and i don't want it to use the default namespace resolvers and connection. However all is working fine for me with the above fix :+1:
