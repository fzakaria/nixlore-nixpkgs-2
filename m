From: "tshakah" <tshakah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package docker-compose not working anymore under Linux
Date: Mon, 06 Dec 2021 18:47:51 +0000
Message-ID: <147450.c987060747@nixpkgs.nixlore.dev>
In-Reply-To: <147450@nixpkgs.nixlore.dev>
References: <147450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147450#issuecomment-987060747
X-GitHub-Login: tshakah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's strange. I'm on NixOS, but installing docker-compose `1.29.2` still lets me run `docker-compose`. Saying that, I haven't installed anything - I just have docker itself (version `20.10.9`).

Since yours is more recent, I'm surprised it doesn't have `compose`. 

There _is_ a `docker-compose_2` package available, whose source is https://github.com/docker/compose. What happens if you try that?

Someone raised an Arch ticket that looks related to this: https://bugs.archlinux.org/task/72281

There is more information on v2: https://docs.docker.com/compose/cli-command/
