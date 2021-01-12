From: "yeetpro420" <yeetpro420@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/auto-cpufreq: init module
Date: Tue, 12 Jan 2021 18:54:01 +0000
Message-ID: <109065.c758865341@nixpkgs.nixlore.dev>
In-Reply-To: <109065@nixpkgs.nixlore.dev>
References: <109065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109065#issuecomment-758865341
X-GitHub-Login: yeetpro420
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just did some tests and the log file doesn't seem to clear on reboot or service stop. We could add some timer/service to do `echo > /var/log/auto-cpufreq.log`. The file needs to exist, but the echo would clear the file.
