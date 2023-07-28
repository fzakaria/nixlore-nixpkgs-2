From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wayfire-plugins-extra: init at 0.7.5; wayfire: refactor
Date: Fri, 28 Jul 2023 17:22:22 +0000
Message-ID: <236041.c1656045713@nixpkgs.nixlore.dev>
In-Reply-To: <236041@nixpkgs.nixlore.dev>
References: <236041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236041#issuecomment-1656045713
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bug found: wcm is not accessible outside wayfirePackages

I had an old expression that loaded wcm and wayfire, and it broke with this update.

This should be easy to fixup: a throw message on aliases.nix
