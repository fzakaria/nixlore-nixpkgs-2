From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-wide: rename nixos-rebuild to nixos-config
Date: Thu, 15 Oct 2020 11:27:35 +0000
Message-ID: <100578.c709219975@nixpkgs.nixlore.dev>
In-Reply-To: <100578@nixpkgs.nixlore.dev>
References: <100578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100578#issuecomment-709219975
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does not feel any less weird to me, we are not `build`ing or `switch`ing a configuration, we are rebuilding a system using a configuration. If anything it would make sense to just name the command `nixos` as was proposed before.

But if we rename it we should also apply all the other proposed breaking changes, to avoid people having to migrate twice.

Not sure who proposed it and where, though. **Edit:** Looks like I was thinking of this: https://github.com/NixOS/nixpkgs/issues/54188
