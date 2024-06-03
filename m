From: "natsukagami" <natsukagami@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qt6.wrapQtAppsHook: also wrap scripts, pretty error, show hints
Date: Mon, 03 Jun 2024 02:36:21 +0000
Message-ID: <181465.c2144172882@nixpkgs.nixlore.dev>
In-Reply-To: <181465@nixpkgs.nixlore.dev>
References: <181465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181465#issuecomment-2144172882
X-GitHub-Login: natsukagami
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran into two problems with this today :( 

1. The [Nixpkgs Manual](https://nixos.org/manual/nixpkgs/stable/#sec-language-qt) still mentions that scripts are not wrapped.
2. Any options to opt-out of scripts specifically? Automatically wrapping scripts broke them in `plasma-workspace` if they expect scripts to remain scripts (#316784 for plasma 6, I suspect they broke plasma 5 as well)
