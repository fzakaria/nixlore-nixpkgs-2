From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchFromBittorrent: init
Date: Sun, 19 Feb 2023 15:05:30 +0000
Message-ID: <212930.c1436012544@nixpkgs.nixlore.dev>
In-Reply-To: <212930@nixpkgs.nixlore.dev>
References: <212930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212930#issuecomment-1436012544
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> there are some torrents which aria2 cannot find peers for, and that transmission can, given the same magnet link

did you pass a tracker list with the [bt-tracker](https://aria2.github.io/manual/en/html/aria2c.html#cmdoption-bt-tracker) option?
did you try the [dht-entry-point](https://aria2.github.io/manual/en/html/aria2c.html#cmdoption-dht-entry-point) option mentioned in https://github.com/aria2/aria2/issues/362?
