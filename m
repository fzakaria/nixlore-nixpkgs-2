From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: remove unused null checks
Date: Fri, 19 Aug 2022 08:19:32 +0000
Message-ID: <175406.c1220389430@nixpkgs.nixlore.dev>
In-Reply-To: <175406@nixpkgs.nixlore.dev>
References: <175406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175406#issuecomment-1220389430
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> overwriting some packages to null is not supported and you are on your own.

Is this written down somewhere, like in a nixpkgs style guide? I see a ton of things in `all-packages.nix` setting packages to `null`, even entirely being configured by checking what's null (`rsyslog`).
