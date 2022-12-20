From: "rickhull" <rickhull@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adguardhome: Add schema_version
Date: Tue, 20 Dec 2022 00:33:11 +0000
Message-ID: <176701.c1358678466@nixpkgs.nixlore.dev>
In-Reply-To: <176701@nixpkgs.nixlore.dev>
References: <176701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176701#issuecomment-1358678466
X-GitHub-Login: rickhull
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A config that just specifies services.adguardhome.enable = true; fails to work, because the cfg.settings is no longer an empty map, so the assertions trigger.

Can we make a test for this?
