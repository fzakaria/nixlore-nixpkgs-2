From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python Package Request: Disnake
Date: Wed, 29 Jun 2022 16:44:51 +0000
Message-ID: <178427.c1170227082@nixpkgs.nixlore.dev>
In-Reply-To: <178427@nixpkgs.nixlore.dev>
References: <178427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178427#issuecomment-1170227082
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disnake does use Ffmpeg: https://github.com/DisnakeDev/disnake/blob/9b1758d785d3a415775a4cad5bf8a9325ffa9b42/disnake/player.py#L152
Your expression could also specify `passthru.optional-dependencies`.
I suggest you open a PR with what you have and I'll walk you through it. Make sure to ping me in the PR.
