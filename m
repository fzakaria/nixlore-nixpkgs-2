From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.wxpython_4_1: init at 4.1.0
Date: Sat, 15 Aug 2020 00:22:13 +0000
Message-ID: <95462.r467929268@nixpkgs.nixlore.dev>
In-Reply-To: <95462@nixpkgs.nixlore.dev>
References: <95462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95462#pullrequestreview-467929268
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like we already have a `wxPYTHON_4_0`, it would probably be best to only keep one of each major version (unless the package causes breakages between minor versions as well)
