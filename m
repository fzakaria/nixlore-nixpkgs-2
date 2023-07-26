From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hugo on darwin can't download modules with openssl error, STORE routines::unregistered scheme
Date: Wed, 26 Jul 2023 04:50:28 +0000
Message-ID: <245185.c1650976283@nixpkgs.nixlore.dev>
In-Reply-To: <245185@nixpkgs.nixlore.dev>
References: <245185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245185#issuecomment-1650976283
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not really sure what's ~right, here, but depending on a nix-darwin implementation detail doesn't feel like a step in the right direction.

I _think_ a stock Nix install will still come with a default profile that includes the cert bundle.
