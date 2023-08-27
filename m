From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flatpak can't access system fonts and icons
Date: Sun, 27 Aug 2023 17:10:35 +0000
Message-ID: <119433.c1694717155@nixpkgs.nixlore.dev>
In-Reply-To: <119433@nixpkgs.nixlore.dev>
References: <119433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119433#issuecomment-1694717155
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it possible to make it also work with fontconfig?

That's not a good idea. Those configs are incompatible between fontconfig versions.
