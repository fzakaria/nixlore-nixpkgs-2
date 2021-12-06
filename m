From: "x80486" <x80486@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package docker-compose not working anymore under Linux
Date: Mon, 06 Dec 2021 14:08:15 +0000
Message-ID: <147450.c986808951@nixpkgs.nixlore.dev>
In-Reply-To: <147450@nixpkgs.nixlore.dev>
References: <147450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147450#issuecomment-986808951
X-GitHub-Login: x80486
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somehow, it's not available to `Docker`:

```shell
$ docker compose 
docker: 'compose' is not a docker command.
See 'docker --help'
```

If I run `docker --help` I can't see it either. I have `Docker` installed via the (usual) package manager, and `Docker Compose` installed with `Nix`.
