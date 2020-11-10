From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE applications icon missing and theme broken
Date: Tue, 10 Nov 2020 10:17:06 +0000
Message-ID: <103016.c724606806@nixpkgs.nixlore.dev>
In-Reply-To: <103016@nixpkgs.nixlore.dev>
References: <103016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103016#issuecomment-724606806
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you are missing the icons packages (such as `breeze-icons`) that you enable via qt5ct. There are many such icons packages, e.g:

```
nix search icons
```
