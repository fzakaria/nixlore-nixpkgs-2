From: "sandangel" <sandangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Package the (Pop!_OS) COSMIC Desktop Environment
Date: Mon, 23 May 2022 07:11:01 +0000
Message-ID: <144411.c1134270018@nixpkgs.nixlore.dev>
In-Reply-To: <144411@nixpkgs.nixlore.dev>
References: <144411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144411#issuecomment-1134270018
X-GitHub-Login: sandangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hi, may I ask for the status of this PR? I'm using the pop-shell package but pop-shortcuts and pop-launcher does not work. In this PR could we include the gsettings schema? I tried to add the schema so we I configure in dconf but it didn't work.

```nix
    extraGSettingsOverridePackages = [
      pkgs.gsettings-desktop-schemas
      pkgs.gnome.gnome-shell
      pkgs.gnomeExtensions.pop-shell
    ];
```
