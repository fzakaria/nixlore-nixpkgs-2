From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] obs-studio: 27.0.1 -> 27.2.0
Date: Tue, 15 Feb 2022 13:01:26 +0000
Message-ID: <152697.c1040244991@nixpkgs.nixlore.dev>
In-Reply-To: <152697@nixpkgs.nixlore.dev>
References: <152697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152697#issuecomment-1040244991
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> obs-studio-plugins.obs-websocket breaks with the current OBS release. Will look into that later. Given that their 5.0-alpha has no know working clients according to their [README](https://github.com/obsproject/obs-websocket#client-software), I'm very tempted to mark it broken until they have a working version.

I agree, I believe it is better to ship latest OBS.

If we mark `obs-studio-plugins.obs-websocket` broken, should we include an indication about how to use previous OBS release?
