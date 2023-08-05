From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] altserver-linux: cleanup and rename from alt-server / AltServer-Linux
Date: Sat, 05 Aug 2023 16:40:11 +0000
Message-ID: <247229.c1666550292@nixpkgs.nixlore.dev>
In-Reply-To: <247229@nixpkgs.nixlore.dev>
References: <247229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247229#issuecomment-1666550292
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd prefer to keep it as it is, as having an `altserver` might confuse darwin users. Something like `altserver = if stdenv.isLinux then altserver-linux else ...` could of course be done if the one for macOS is packaged.
