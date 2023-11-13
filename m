From: "Avimitin" <Avimitin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: newlib fails to cross-compile for arm-embedded
Date: Mon, 13 Nov 2023 09:37:33 +0000
Message-ID: <188817.c1807781609@nixpkgs.nixlore.dev>
In-Reply-To: <188817@nixpkgs.nixlore.dev>
References: <188817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188817#issuecomment-1807781609
X-GitHub-Login: Avimitin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ... and was told (on NixOS Matrix) to either omit `.buildPackages` or use `.__splicedPackages`.

Do you know why adding sub attrs `buildPackages` will cause this failure?
