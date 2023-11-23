From: "telotortium" <telotortium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/anki-sync-server: init
Date: Thu, 23 Nov 2023 02:15:05 +0000
Message-ID: <257692.c1823744795@nixpkgs.nixlore.dev>
In-Reply-To: <257692@nixpkgs.nixlore.dev>
References: <257692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257692#issuecomment-1823744795
X-GitHub-Login: telotortium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @de11n in the manual test, why isn't my introduced option `services.anki-sync-server.enable` producing a correct reference `#opt-services.anki-sync-server.enable`?

Figured it out - I had to add my new module to nixos/modules/module-list.nix
