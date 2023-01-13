From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/photoprism: init module
Date: Fri, 13 Jan 2023 04:42:37 +0000
Message-ID: <207567.c1381308768@nixpkgs.nixlore.dev>
In-Reply-To: <207567@nixpkgs.nixlore.dev>
References: <207567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207567#issuecomment-1381308768
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @nyanloutre you suggest renaming `extraConfig` to `settings`? I only tested the manage command with `passwd` and it worked without the `nsenter`.

Always when possible, structured `settings` should be preferred against stringly `extraConfig`.
