From: "dadada" <dadada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/gitea: add cache option
Date: Sat, 09 Jan 2021 14:31:55 +0000
Message-ID: <108848.c757247738@nixpkgs.nixlore.dev>
In-Reply-To: <108848@nixpkgs.nixlore.dev>
References: <108848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108848#issuecomment-757247738
X-GitHub-Login: dadada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
>     "redis".unixSocket = "/run/redis/redis.sock"; # mutually exclusive with (user, host, port)
> ```

Or just `"redis".useLocal = true` and do the magic there.
