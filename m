From: "bertof" <bertof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nfd: init at 0.7.1
Date: Tue, 16 Nov 2021 10:02:47 +0000
Message-ID: <144010.c970110911@nixpkgs.nixlore.dev>
In-Reply-To: <144010@nixpkgs.nixlore.dev>
References: <144010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144010#issuecomment-970110911
X-GitHub-Login: bertof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was able to compile NFD, but I noticed that it's trying to load a config file from inside its store path 

Yes, it does search for `nfd.conf` or `nfd.conf.sample` by default.

> Is it possible to configure it so that the default config file location is `/etc/ndn/nfd.conf`?
> 
> Edit, I think you can do this by configuring with `--sysconfdir=/etc`

I'm not entirely sure it is possible without a patch but I'll give it a try
