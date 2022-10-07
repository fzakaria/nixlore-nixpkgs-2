From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/i18n: add option for character set
Date: Fri, 07 Oct 2022 22:36:08 +0000
Message-ID: <189075.c1272137086@nixpkgs.nixlore.dev>
In-Reply-To: <189075@nixpkgs.nixlore.dev>
References: <189075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189075#issuecomment-1272137086
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@das-g it might work to just replace `locale` with `${pkgs.locale}/bin/locale`.
