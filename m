From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aliases: add linux_5_15 aliases
Date: Tue, 02 Nov 2021 00:34:46 +0000
Message-ID: <144166.c956999384@nixpkgs.nixlore.dev>
In-Reply-To: <144166@nixpkgs.nixlore.dev>
References: <144166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144166#issuecomment-956999384
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27, would it help the migration to add a throw to aliases pointing out to the change?

`linuxPackages_5_15 = throw "Deprecated; [Reference]"`
