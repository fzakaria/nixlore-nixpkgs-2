From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Compressed firmware
Date: Thu, 26 May 2022 07:04:49 +0000
Message-ID: <172820.c1138231123@nixpkgs.nixlore.dev>
In-Reply-To: <172820@nixpkgs.nixlore.dev>
References: <172820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172820#issuecomment-1138231123
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This breaks if `hardware.firmware` is empty

Can you share an example?  `(nixos { hardware.firmware = []; }).config.hardware.firmware` builds.

> or only has `lib/firmware` directories which are empty.

This one I can reproduce.
