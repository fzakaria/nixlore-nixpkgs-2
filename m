From: "kolpav" <kolpav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steampipe doesn't start
Date: Tue, 14 Feb 2023 08:23:24 +0000
Message-ID: <215945.c1429315570@nixpkgs.nixlore.dev>
In-Reply-To: <215945@nixpkgs.nixlore.dev>
References: <215945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215945#issuecomment-1429315570
X-GitHub-Login: kolpav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `steampipe` makes assumptions about filesystem and tries to install packages on its own

https://github.com/turbot/steampipe/blob/e88d75a692ed6f7fb131bd153d1375a6036d53ef/pkg/db/db_local/install.go#L194-L203

maybe there is some obvious patch on nix side so `steampipe` can install its embeded postgre binnary somehow.
