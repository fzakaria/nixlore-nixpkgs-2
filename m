From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/x11: refactor XKB options into a single attrset
Date: Tue, 31 Oct 2023 18:33:59 +0000
Message-ID: <259891.c1787772081@nixpkgs.nixlore.dev>
In-Reply-To: <259891@nixpkgs.nixlore.dev>
References: <259891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259891#issuecomment-1787772081
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@l0b0 was there a reason not to convert `services.xserver.extraLayouts` to `services.xserver.xkb.extraLayouts` ? Looks kind of weird having layout and extraLayouts on different levels, and extraLayout writes an xkb config file.
