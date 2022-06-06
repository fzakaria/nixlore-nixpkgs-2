From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: keycloak: CRC errors on keycloak 17.0.1
Date: Mon, 06 Jun 2022 22:33:25 +0000
Message-ID: <170539.c1148000536@nixpkgs.nixlore.dev>
In-Reply-To: <170539@nixpkgs.nixlore.dev>
References: <170539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170539#issuecomment-1148000536
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not able to reproduce this in `nixos-unstable`, but it looks like this issue was/is caused by https://github.com/madler/zlib/issues/618 and could be fixed by https://github.com/madler/zlib/commit/ec3df00224d4b396e2ac6586ab5d25f673caa4c2. Are you still experiencing this? If so, we should try pulling in the patch.
