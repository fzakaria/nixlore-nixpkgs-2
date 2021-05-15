From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ackee: init at 3.1.1
Date: Sat, 15 May 2021 15:14:33 +0000
Message-ID: <122822.c841678190@nixpkgs.nixlore.dev>
In-Reply-To: <122822@nixpkgs.nixlore.dev>
References: <122822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122822#issuecomment-841678190
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the helpful review @aanderse!

The module now uses `mkDefault`, I still added all the default settings to the `default` option. I hope they get displayed on https://search.nixos.org/options that way?
Also renamed `settingsFile` to `environmentFile` and enable mongodb by default
