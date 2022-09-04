From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/i18n: add option for character set
Date: Sun, 04 Sep 2022 12:53:56 +0000
Message-ID: <189075.c1236335130@nixpkgs.nixlore.dev>
In-Reply-To: <189075@nixpkgs.nixlore.dev>
References: <189075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189075#issuecomment-1236335130
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> there will be an `initrd` copy for every system generation in `/boot`

Not quite — if the initrd is the same between generations it's not copied.
