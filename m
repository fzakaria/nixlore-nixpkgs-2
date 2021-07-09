From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] plasma5: 5.21.5 -> 5.22
Date: Fri, 09 Jul 2021 19:15:27 +0000
Message-ID: <127389.c877403101@nixpkgs.nixlore.dev>
In-Reply-To: <127389@nixpkgs.nixlore.dev>
References: <127389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127389#issuecomment-877403101
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Konsole looks like it's using the default theme

Is konsole installed via `nix-env/nix profile`, or added to system packages?

In case of local installation there could be wrapped libraries version mismatch

> undefined symbol: _ZN4KJob14percentChangedEPS_mNS_14QPrivateSignalE

Seems like it has same reason as issue above: library version mismatch
