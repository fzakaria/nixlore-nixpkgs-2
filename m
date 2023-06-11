From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] atlauncher: init at 3.4.28.1
Date: Sun, 11 Jun 2023 14:23:01 +0000
Message-ID: <237183.c1586183319@nixpkgs.nixlore.dev>
In-Reply-To: <237183@nixpkgs.nixlore.dev>
References: <237183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237183#issuecomment-1586183319
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The icon doesn't load because it's not found. You can copy a PNG to a specific folder (ex: [1]) or reference an icon downloaded from the Internet by using fetchurl for example.

The first approach is better because in the future an icon pack can override the default icon.

If the project has no icon, you can try using a generic one such as java or another default [2].

[1] https://github.com/NixOS/nixpkgs/blob/6e56adb22679971dfe9343f713786f9cb89b83da/pkgs/applications/office/trilium/desktop.nix#L62
[2] https://specifications.freedesktop.org/icon-naming-spec/icon-naming-spec-latest.html
