From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mlterm: darwin fixes
Date: Fri, 09 Jun 2023 06:27:01 +0000
Message-ID: <225548.c1584042626@nixpkgs.nixlore.dev>
In-Reply-To: <225548@nixpkgs.nixlore.dev>
References: <225548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225548#issuecomment-1584042626
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/223620190

I have looked at the code; as mlterm uses openssl directly, I think it is reasonable to list openssl as a dependency. (And mlterm is listed as still-failing in the libssh2 PR)
