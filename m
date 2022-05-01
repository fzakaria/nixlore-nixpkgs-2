From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Disable GRUB by default
Date: Sun, 01 May 2022 17:22:01 +0000
Message-ID: <171149.c1114291161@nixpkgs.nixlore.dev>
In-Reply-To: <171149@nixpkgs.nixlore.dev>
References: <171149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171149#issuecomment-1114291161
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a better way to fix tests other than manually adding ``boot.loader.grub.enable = true;`` to each test?
Playing with ``testing-python.nix`` and ``build-vms.nix`` and not really getting anywhere.
