From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.03] Nautilus unable to open GVFS paths
Date: Mon, 23 Nov 2020 07:22:17 +0000
Message-ID: <89542.c731976512@nixpkgs.nixlore.dev>
In-Reply-To: <89542@nixpkgs.nixlore.dev>
References: <89542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89542#issuecomment-731976512
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed, that I also can't change preferences in nautilus: [zipped video](https://github.com/NixOS/nixpkgs/files/5581440/nautilus_settings.zip) (because github).

Might be related to me just using nautilus without gnome as a DE and/or this:
```
$ gsettings list-schemas
No schemas installed
```

My guess is, something's missing, that's actually a dependency of nautilus.

Edit: The solution to the preference problem was `programs.dconf.enable = true;`.
