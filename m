From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packagekit: update to flakes branch
Date: Wed, 09 Feb 2022 00:59:48 +0000
Message-ID: <94055.c1033218897@nixpkgs.nixlore.dev>
In-Reply-To: <94055@nixpkgs.nixlore.dev>
References: <94055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94055#issuecomment-1033218897
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm `org.freedesktop.packagekit.system-sources-refresh` triggered by the refresh in GNOME Software works. GNOME Software is still empty – I guess that depends on https://github.com/NixOS/nixpkgs/issues/15932.

Can confirm the following works:

```
pkcon get-packages
pkcon install celluloid
```

Had to increase the VM memory limit (get-packages froze on 2G).

Can you please rebase/squash?
