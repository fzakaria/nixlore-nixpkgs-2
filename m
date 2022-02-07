From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pipewire Update Broke EasyEffects
Date: Mon, 07 Feb 2022 16:46:51 +0000
Message-ID: <158476.c1031682198@nixpkgs.nixlore.dev>
In-Reply-To: <158476@nixpkgs.nixlore.dev>
References: <158476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158476#issuecomment-1031682198
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No crashes here but I can't add any effects either:
```
(easyeffects:12287): dconf-WARNING **: 18:44:02.300: failed to commit changes to dconf: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name ca.desrt.dconf was not provided by any .service files
```

The easyeffects sink, output volume and spectrum nodes show up in my patchbay as expected though and changing the volume in easyeffects works.
