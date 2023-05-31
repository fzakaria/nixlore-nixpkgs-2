From: "Gerschtli" <Gerschtli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OCI container registry login variable expansion bug
Date: Wed, 31 May 2023 06:58:46 +0000
Message-ID: <235075.c1569602501@nixpkgs.nixlore.dev>
In-Reply-To: <235075@nixpkgs.nixlore.dev>
References: <235075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235075#issuecomment-1569602501
X-GitHub-Login: Gerschtli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is probably best to call `escapeShellArg` on the username, then every value would just work.
