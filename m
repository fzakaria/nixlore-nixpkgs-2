From: "L-as" <L-as@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update alsa packages
Date: Mon, 20 Dec 2021 00:56:36 +0000
Message-ID: <151357.c997502187@nixpkgs.nixlore.dev>
In-Reply-To: <151357@nixpkgs.nixlore.dev>
References: <151357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151357#issuecomment-997502187
X-GitHub-Login: L-as
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Discussion in https://github.com/NixOS/nixpkgs/issues/21751 is relevant, albeit in the case of `alsa-firmware`, the output seemingly doesn't actually differ depending on the platform (tested with `diff -r`). I'm not sure what it's compiling, but it will probably work fine even on when cross-compiled.
