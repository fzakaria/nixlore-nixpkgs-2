From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing cursor theme in GNOME
Date: Mon, 04 Oct 2021 19:07:02 +0000
Message-ID: <140505.c933772037@nixpkgs.nixlore.dev>
In-Reply-To: <140505@nixpkgs.nixlore.dev>
References: <140505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140505#issuecomment-933772037
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have heard about Plasma state messing up with systems long after it was gone.

I would look at what is stored in the settings:

```
$ dconf read /org/gnome/desktop/interface/cursor-theme
'Adwaita'
```

Maybe also look at `~/.config/gtk-3.0/settings.ini`.
