From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkShell should output a file with all buildInputs listed.
Date: Tue, 11 Aug 2020 16:51:35 +0000
Message-ID: <95191.c672086340@nixpkgs.nixlore.dev>
In-Reply-To: <95191@nixpkgs.nixlore.dev>
References: <95191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95191#issuecomment-672086340
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There could be an attribute on it like `runtimeDeps` that would allow us to do this. This would preserve the default behavior of mkShell that it shouldn't build.
