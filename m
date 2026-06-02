From: "Aitanuqui" <Aitanuqui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME 42: On-screen keyboard broken
Date: Tue, 02 Jun 2026 21:36:47 +0000
Message-ID: <172629.c4607210852@nixpkgs.nixlore.dev>
In-Reply-To: <172629@nixpkgs.nixlore.dev>
References: <172629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172629#issuecomment-4607210852
X-GitHub-Login: Aitanuqui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found a fix with
```
i18n.inputMethod.enable = lib.mkForce false;
```

I wonder what part of it interferes with the OSK in a way it won't open it.

In Firefox I usually have to click/tap twice for the OSK to pop up. In GTK4 apps the OSK seems to work much better, though.
FWIW, if [this](https://issues.chromium.org/issues/510839988) gets implemented, we may be closer to using the OSK in chromium-based apps.
