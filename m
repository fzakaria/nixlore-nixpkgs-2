From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: add extraPatches arg
Date: Thu, 22 Dec 2022 15:27:31 +0000
Message-ID: <207254.c1362972582@nixpkgs.nixlore.dev>
In-Reply-To: <207254@nixpkgs.nixlore.dev>
References: <207254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207254#issuecomment-1362972582
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thank you for your contribution.

> Add extraPatches arg ty allows us to configure patches for qemu from an external overlay.

I don't understand why `yourQemuPackage.overrideAttrs (old: { patches = old.patches ++ [ ./your-patch ]; })` is not enough for this usecase?
