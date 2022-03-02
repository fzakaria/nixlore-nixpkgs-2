From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing cursor theme in GNOME
Date: Wed, 02 Mar 2022 03:15:25 +0000
Message-ID: <140505.c1056113630@nixpkgs.nixlore.dev>
In-Reply-To: <140505@nixpkgs.nixlore.dev>
References: <140505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140505#issuecomment-1056113630
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a similar issue when I am trying to switch from Gnome X to Gnome Wayland:

```
[ryantm@home2:~]$ dconf read /org/gnome/desktop/interface/cursor-theme

[ryantm@home2:~]$ gnome-terminal
# Failed to load cursor theme Adwaita
# Failed to load cursor theme Adwaita
# Error creating terminal: Message recipient disconnected from message bus without replying
```
