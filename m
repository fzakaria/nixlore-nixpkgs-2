From: "senorsmile" <senorsmile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anki: 2.1.15 -> 2.1.60
Date: Sun, 26 Mar 2023 15:56:10 +0000
Message-ID: <221229.c1484140329@nixpkgs.nixlore.dev>
In-Reply-To: <221229@nixpkgs.nixlore.dev>
References: <221229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221229#issuecomment-1484140329
X-GitHub-Login: senorsmile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my system which is working, I have

```
$ echo $QT_PLUGIN_PATH
/home/senorsmile/.nix-profile/lib/qt4/plugins:/home/senorsmile/.nix-profile/lib/kde4/plugins:/etc/profiles/per-user/senorsmile/lib/qt4/plugins:/etc/profiles/per-user/senorsmile/lib/kde4/plugins:/nix/var/nix/profiles/default/lib/qt4/plugins:/nix/var/nix/profiles/default/lib/kde4/plugins:/run/current-system/sw/lib/qt4/plugins:/run/current-system/sw/lib/kde4/plugins
```

```
$ echo $QT_QPA_PLATFORM

```

Note that QT_QPA_PLATFORM is empty and the QT_PLUGIN_PATH only has qt4 paths.
