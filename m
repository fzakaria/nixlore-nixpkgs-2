From: "matklad" <matklad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/plasma: use upstream xsession/wayland files
Date: Wed, 28 Oct 2020 09:23:35 +0000
Message-ID: <100057.c717806665@nixpkgs.nixlore.dev>
In-Reply-To: <100057@nixpkgs.nixlore.dev>
References: <100057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100057#issuecomment-717806665
X-GitHub-Login: matklad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pasqui23 see https://github.com/NixOS/nixpkgs/issues/43757#issuecomment-618710712

Specifically, `env KWIN_FORCE_OWN_QPA=1 kwin_wayland --version` fixes this particular error for me.
