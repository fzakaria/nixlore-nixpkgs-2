From: "immae" <immae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mariadb: support multiple versions
Date: Tue, 15 Mar 2022 13:29:00 +0000
Message-ID: <149684.c1067989829@nixpkgs.nixlore.dev>
In-Reply-To: <149684@nixpkgs.nixlore.dev>
References: <149684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149684#issuecomment-1067989829
X-GitHub-Login: immae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nixos might not package this kind of applications, but it’s a common occurence in symfony (doctrine) websites for instance: https://symfony.com/doc/current/reference/configuration/doctrine.html#doctrine-dbal-configuration . It’s the equivalent of `postgresql.psqlSchema` for postgresql (although in mariadb it’s more a protocol information than a schema information)
