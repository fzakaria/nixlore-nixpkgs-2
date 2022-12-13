From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Problem with gnome-keyring after fingerprint auth
Date: Tue, 13 Dec 2022 11:22:04 +0000
Message-ID: <136286.c1348260566@nixpkgs.nixlore.dev>
In-Reply-To: <136286@nixpkgs.nixlore.dev>
References: <136286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136286#issuecomment-1348260566
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar I did not explicitly, but looks like it is true:

```
$ nixos-option services.gnome.gnome-keyring.enable
Value:
true

Default:
false

Type:
"boolean"

Description:
{
  text = ''
    Whether to enable GNOME Keyring daemon, a service designed to
    take care of the user's security credentials,
    such as user names and passwords.
  '';
}

Declared by:
[ "/nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/services/desktops/gnome/gnome-keyring.nix" ]

Defined by:
[
  "/nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/services/x11/desktop-managers/gnome.nix"
  "/nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/programs/geary.nix"
]
```
