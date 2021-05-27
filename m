From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-desktop: set dbus default for firefox
Date: Thu, 27 May 2021 03:11:36 +0000
Message-ID: <123777.c849284641@nixpkgs.nixlore.dev>
In-Reply-To: <123777@nixpkgs.nixlore.dev>
References: <123777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123777#issuecomment-849284641
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, I'm using firefox on X11. When i launch element manually the same way as the wrapper script, just without the `MOZ_DBUS_REMOTE` variable, everything works fine. When element is launched with that variable set, and i already have a browser running, clicking links results in the "Firefox is already running, but is not responding..." error.
