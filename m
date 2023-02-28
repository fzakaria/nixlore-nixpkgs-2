From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME Shell extensions: gsettings does not find the schema.
Date: Tue, 28 Feb 2023 16:29:57 +0000
Message-ID: <92265.c1448484279@nixpkgs.nixlore.dev>
In-Reply-To: <92265@nixpkgs.nixlore.dev>
References: <92265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92265#issuecomment-1448484279
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is unrelated to this issue. The extension needs to be patched in https://github.com/NixOS/nixpkgs/blob/a9bf34a2e57e94c8ef1d37eeb7000ed0f18188f5/pkgs/desktops/gnome/extensions/extensionOverrides.nix Similarly to what is done in https://nixos.org/manual/nixpkgs/stable/#ssec-gnome-common-issues-unwrappable-package-gsettings-c
