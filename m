From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libadwaita, gnome-text-editor: add darwin support
Date: Tue, 02 Aug 2022 19:32:17 +0000
Message-ID: <184297.c1203129857@nixpkgs.nixlore.dev>
In-Reply-To: <184297@nixpkgs.nixlore.dev>
References: <184297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184297#issuecomment-1203129857
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you also add the error message into the commit message, something like:

```
Tests had to be disabled on Darwin because they fail with the same error as https://bugs.freebsd.org/bugzilla/show_bug.cgi?id=264947 on Hydra:

    In file included from ../tests/test-style-manager.c:10:
    ../src/adw-settings-private.h:16:10: fatal error: 'adw-enums-private.h' file not found
```
