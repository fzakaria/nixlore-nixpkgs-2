From: "louwers" <louwers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_No_such_schema_=E2=80=9Corg.gnome.mutter=E2=80=9D?=
Date: Fri, 17 Jun 2022 09:41:50 +0000
Message-ID: <114514.c1158698485@nixpkgs.nixlore.dev>
In-Reply-To: <114514@nixpkgs.nixlore.dev>
References: <114514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114514#issuecomment-1158698485
X-GitHub-Login: louwers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried this but no luck...

```
  services.xserver.desktopManager.gnome = {
   enable = true;
   extraGSettingsOverrides = ''
     [org.gnome.mutter]
     experimental-features=['scale-monitor-framebuffer']
   '';
  };
```
