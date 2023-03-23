From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Pipewire 0.3.67 + big module cleanup
Date: Thu, 23 Mar 2023 11:12:59 +0000
Message-ID: <220332.c1481002662@nixpkgs.nixlore.dev>
In-Reply-To: <220332@nixpkgs.nixlore.dev>
References: <220332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220332#issuecomment-1481002662
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Configuring PW, PW-pulse etc. "Put a file with some text into /etc" is about as low-level as it gets. That's documentation on the level I'd expect to find on the Arch Wiki, not in NixOS.

I'm thinking resurrecting the `config` options and simply `toJSON`ing the values into files in `pipewire.conf.d` etc. in the module; an abstract interface.
