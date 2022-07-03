From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radioboat: init at 0.2.1
Date: Sun, 03 Jul 2022 14:01:36 +0000
Message-ID: <179893.r1026858551@nixpkgs.nixlore.dev>
In-Reply-To: <179893@nixpkgs.nixlore.dev>
References: <179893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179893#pullrequestreview-1026858551
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I've noticed an unhealthy increase of CPU usage (up to 100% for me) after I close `mpv`. It stays like this until I forcefully `kill -9` the main process because the interface itself becomes unresponsive. I'm pretty sure that's an upstream issue though. I think there's some kind of a loop that queries the state of `mpv` but since that process no longer exists, it just keeps repeating that over and over again.
