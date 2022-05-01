From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Disable GRUB by default
Date: Sun, 01 May 2022 15:48:19 +0000
Message-ID: <171149.c1114269484@nixpkgs.nixlore.dev>
In-Reply-To: <171149@nixpkgs.nixlore.dev>
References: <171149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171149#issuecomment-1114269484
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

``nixos/grub: default to disable`` _does_ change ``defaultText = literalExpression "!config.boot.isContainer";`` though... hmm...
