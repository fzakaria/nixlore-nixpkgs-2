From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: symfony-cli prefers host's PHP binaries over binaries installed by Nix
Date: Fri, 28 Apr 2023 18:35:33 +0000
Message-ID: <228735.c1527945381@nixpkgs.nixlore.dev>
In-Reply-To: <228735@nixpkgs.nixlore.dev>
References: <228735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228735#issuecomment-1527945381
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That does not make sense. Why does Symfony not use the correct PHP from PATH? I would expect any proper PATH respecting program to return the same thing as `which`.
