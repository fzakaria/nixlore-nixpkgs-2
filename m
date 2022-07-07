From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_No_such_schema_=E2=80=9Corg.gnome.mutter=E2=80=9D?=
Date: Thu, 07 Jul 2022 14:31:30 +0000
Message-ID: <114514.c1177709271@nixpkgs.nixlore.dev>
In-Reply-To: <114514@nixpkgs.nixlore.dev>
References: <114514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114514#issuecomment-1177709271
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can also be done quite easily through home-manager:

```nix
{
  dconf.settings = {
    "org/gnome/mutter" = {
      experimental-features = [ "scale-monitor-framebuffer" ];
    };
  };
}
```
