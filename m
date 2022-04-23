From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rabbitmq-server: switch to python3
Date: Sat, 23 Apr 2022 12:02:45 +0000
Message-ID: <169684.c1107460226@nixpkgs.nixlore.dev>
In-Reply-To: <169684@nixpkgs.nixlore.dev>
References: <169684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169684#issuecomment-1107460226
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think `make` itself segfaults, but the process it spawns, here: https://github.com/rabbitmq/rabbitmq-server/blob/fd923677ec9045fbc77e1b9750c2ee2f115342ee/Makefile#L61
