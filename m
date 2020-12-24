From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Kicad: 5.1.8 -> 5.1.9
Date: Thu, 24 Dec 2020 14:47:13 +0000
Message-ID: <107467.c750902003@nixpkgs.nixlore.dev>
In-Reply-To: <107467@nixpkgs.nixlore.dev>
References: <107467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107467#issuecomment-750902003
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> on x86_64-darwin

i believe until #98538 is merged, our kicad can't work on darwin

there's still a comment in default.nix calling out libngspice as linux only, but that has been fixed
i don't have a way of confirming that issue is actually resolved though
