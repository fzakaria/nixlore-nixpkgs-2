From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nextcloud fresh install - Error: Command "upgrade" is not defined.
Date: Sat, 30 Jan 2021 15:08:13 +0000
Message-ID: <111175.c770225795@nixpkgs.nixlore.dev>
In-Reply-To: <111175@nixpkgs.nixlore.dev>
References: <111175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111175#issuecomment-770225795
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am running into this error as well with about the same config as `afix-space`. Specifically I'm using [this](https://gist.github.com/jneplokh/62c4d8e79421a9bf8174c8c275163734) configuration without the nginx stuff (e.g. lines 5 to 27 commented out and `services.nextcloud.nginx.enable` not set) for `nextcloud20` on both nixpkgs master and release-20.09. I'll try it in a VM and report back..
