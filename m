From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tremor-rs: init at 0.10.1
Date: Sun, 14 Feb 2021 23:33:24 +0000
Message-ID: <112004.c778860937@nixpkgs.nixlore.dev>
In-Reply-To: <112004@nixpkgs.nixlore.dev>
References: <112004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112004#issuecomment-778860937
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @SuperSandro2000 Is there a way I can modify the build phase just for darwin and not for other platforms?
> ref: [nixos.org/manual/nixpkgs/stable/#sec-darwin](https://nixos.org/manual/nixpkgs/stable/#sec-darwin)

What do you want to do? We can set darwin specific stuff like ``++ lib.optionals stdenv.isDarwin [ clang ];``.
