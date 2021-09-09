From: "MayNiklas" <MayNiklas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/owncast: init at 0.0.8
Date: Thu, 09 Sep 2021 12:07:53 +0000
Message-ID: <136233.c916031342@nixpkgs.nixlore.dev>
In-Reply-To: <136233@nixpkgs.nixlore.dev>
References: <136233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136233#issuecomment-916031342
X-GitHub-Login: MayNiklas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pinpox the live stream get's temporary saved in webroot/hls -> webroot unfortunally is not read only.
The webroot & static folders are only used for temporary files and can be deleted at any point without loosing data!

With your help, I was able to replace `preStart` through `systemd.tmpfiles.rules` .
One thing I'm not 100% sure about: how will this behave with updates?
Is there a better solution for it?

@aanderse I think I fixed all the issues you've mentioned.
I'm going to request another review.

Thank you in advance!
