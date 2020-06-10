From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/redis: add redis group
Date: Wed, 10 Jun 2020 14:41:15 +0000
Message-ID: <90027.c642054994@nixpkgs.nixlore.dev>
In-Reply-To: <90027@nixpkgs.nixlore.dev>
References: <90027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90027#issuecomment-642054994
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In particular this allows to have a `redis` group that has access to `redis` unix socket.

Which is why DynamicUser is out of the question, right.
