From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dolphin file manager doesn't create PDF and DJVU thumbnails
Date: Mon, 17 Jul 2023 23:17:52 +0000
Message-ID: <153983.c1639022684@nixpkgs.nixlore.dev>
In-Reply-To: <153983@nixpkgs.nixlore.dev>
References: <153983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153983#issuecomment-1639022684
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the way, logs (with `QT_LOGGING_RULES="org.kde.dolphin=true"`) unfortunately aren't useful at all:
```
org.kde.dolphin: Failed to generate hover sequence preview #n for file "file:///path/to/file.pdf" (attempt n/3)
```
