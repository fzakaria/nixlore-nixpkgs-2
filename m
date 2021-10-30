From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] invidious: init
Date: Sat, 30 Oct 2021 06:14:50 +0000
Message-ID: <136993.c955157335@nixpkgs.nixlore.dev>
In-Reply-To: <136993@nixpkgs.nixlore.dev>
References: <136993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136993#issuecomment-955157335
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’ve been running this for over a month now and it seems to run reasonably stable. The segfault still occurs from time to time, though that seems to be a known upstream issue (https://github.com/iv-org/invidious/issues/1439). We could make this less noticeable by setting the systemd service to restart `on-failure`.

Aside from that, I don’t know if there is anything left to do for this to get merged.
