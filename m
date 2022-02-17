From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: Add xdg-utils/bin to PATH
Date: Thu, 17 Feb 2022 19:03:33 +0000
Message-ID: <160462.r886416919@nixpkgs.nixlore.dev>
In-Reply-To: <160462@nixpkgs.nixlore.dev>
References: <160462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160462#pullrequestreview-886416919
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Not sure about this. IIRC we once decided against this (it's a known issue at least) but we're already doing it for some other packages like Chromium so it should be acceptable. I'd like to get a second opinion on it though.
**Edit:** Nvm, seems like I'm guilty of adding it for Chromium (https://github.com/NixOS/nixpkgs/pull/96922 but IIRC it was due to requests from users) and given that I didn't see any objections back then it should definitely be fine for Signal-Desktop as well.

The reasoning against this change is that a lot of tools/applications depend on xdg-open and it should be installed user/systems-wide, if desired (otherwise we'll have to patch most Electron apps, etc.).
