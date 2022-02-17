From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nwg-panel: 0.5.7 -> 0.6.1
Date: Thu, 17 Feb 2022 02:27:53 +0000
Message-ID: <159600.r885358054@nixpkgs.nixlore.dev>
In-Reply-To: <159600@nixpkgs.nixlore.dev>
References: <159600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159600#pullrequestreview-885358054
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The upstream package depends on a python3 package that is currently missing: [`dasbus`](https://github.com/rhinstaller/dasbus).

The package still works, but the newly added "tray" module does not work without `dasbus` (another dbus python package).

We can merge this as-is and add the missing Python 3 package subsequently.
