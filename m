From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: keycloak: CRC errors on keycloak 17.0.1
Date: Tue, 07 Jun 2022 10:11:57 +0000
Message-ID: <170539.c1148470441@nixpkgs.nixlore.dev>
In-Reply-To: <170539@nixpkgs.nixlore.dev>
References: <170539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170539#issuecomment-1148470441
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Okay, with what nixpkgs commit? Can you update the reproducer config to trigger the failure once again?

- https://drone.rz.ens.wtf/Klub-RZ/infrastructure/60 (22.11 - f6c4da49202d79cdab2fdf2bfa3019cde23f007e)
- https://drone.rz.ens.wtf/Klub-RZ/infrastructure/59 (22.05 release)

I will try to minimize the issue again, but I tried quickly, to no avail recently so for now, I will try the zlib patch.
Then, if it fixes it, I will try to minimize the issue and produce an unexpected failing test.
