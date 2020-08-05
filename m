From: "suhr" <suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt applications segfaults
Date: Wed, 05 Aug 2020 07:19:57 +0000
Message-ID: <94645.c669026962@nixpkgs.nixlore.dev>
In-Reply-To: <94645@nixpkgs.nixlore.dev>
References: <94645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94645#issuecomment-669026962
X-GitHub-Login: suhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
> echo $QT_PLUGIN_PATH                                                                                                                                                                                                                         
/home/suhr/.nix-profile/lib/qt4/plugins:/home/suhr/.nix-profile/lib/kde4/plugins:/etc/profiles/per-user/suhr/lib/qt4/plugins:/etc/profiles/per-user/suhr/lib/kde4/plugins:/nix/var/nix/profiles/default/lib/qt4/plugins:/nix/var/nix/profiles/default/lib/kde4/plugins:/run/current-system/sw/lib/qt4/plugins:/run/current-system/sw/lib/kde4/plugins
```

>  BTW, maybe it's not related but I see you are on Kernel 5.4.54 which is a bit old - currently we are at 5.7.11.

Hm, there might be something wrong with my flake configuration...
