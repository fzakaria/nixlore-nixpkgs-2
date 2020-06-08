From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: InfluxDB NixOS module uses `systemd.tmpfiles` for the datadir
Date: Mon, 08 Jun 2020 16:06:19 +0000
Message-ID: <89815.c640723396@nixpkgs.nixlore.dev>
In-Reply-To: <89815@nixpkgs.nixlore.dev>
References: <89815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89815#issuecomment-640723396
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The name is misleading. It's actually a generic mechanism to define the creation of regular files, directories, pipes, ...

Personally, I would prefer it if the services would use StateDirectory and friends instead. But those are not relocatable on a per-service configuration.
