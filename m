From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] services.openssh: support freeform settings
Date: Sun, 09 Oct 2022 21:00:58 +0000
Message-ID: <193757.c1272627218@nixpkgs.nixlore.dev>
In-Reply-To: <193757@nixpkgs.nixlore.dev>
References: <193757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193757#issuecomment-1272627218
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For example if this adds settings different in relation from extraConfig then we can't merge it.

This could be "fixed" by appending setting to extraConfig ? users also have a way out, they could only use `extraConfig` and make `settings` empty.
