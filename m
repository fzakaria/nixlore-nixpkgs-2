From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Meta issue for zoom-us
Date: Thu, 07 Jan 2021 09:19:12 +0000
Message-ID: <107495.c755991391@nixpkgs.nixlore.dev>
In-Reply-To: <107495@nixpkgs.nixlore.dev>
References: <107495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107495#issuecomment-755991391
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that it works better with `QT_QPA_PLATFORM=xcb`, now I have a bigger list of wayland bugs:
- segfault on connect
- right click context menu's don't close
- window management issues (welcome window on top of call window, fullscreening failures)
