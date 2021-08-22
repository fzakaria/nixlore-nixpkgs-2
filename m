From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Keycloak service is broken in recent nixpkgs
Date: Sun, 22 Aug 2021 21:50:23 +0000
Message-ID: <135313.c903335271@nixpkgs.nixlore.dev>
In-Reply-To: <135313@nixpkgs.nixlore.dev>
References: <135313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135313#issuecomment-903335271
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does indeed sound like the connection to the database was lost and it reverted to using the embedded one. I'll see if I can reproduce it and if the default module configuration has to be updated.
