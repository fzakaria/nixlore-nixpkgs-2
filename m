From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal-wlr: add grim to PATH
Date: Tue, 27 Apr 2021 15:45:10 +0000
Message-ID: <120879.c827711486@nixpkgs.nixlore.dev>
In-Reply-To: <120879@nixpkgs.nixlore.dev>
References: <120879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120879#issuecomment-827711486
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The most direct way would be to watch the logs for this and run the `Screenshot` dbus method. A less direct, but much more convenient way would be to try making a screenshot with [`flameshot`](https://github.com/flameshot-org/flameshot) (though do note that you need to restart the flameshot daemon for every screenshot for unrelated issues).
