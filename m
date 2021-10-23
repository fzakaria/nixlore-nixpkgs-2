From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grafana: fix systemd unit
Date: Sat, 23 Oct 2021 12:27:51 +0000
Message-ID: <141187.c950145242@nixpkgs.nixlore.dev>
In-Reply-To: <141187@nixpkgs.nixlore.dev>
References: <141187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141187#issuecomment-950145242
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any reason why you didn't remove the `SystemCallFilter` settings even though these were removed upstream @erdnaxe ? :)

`SystemCallFilter` was removed to support Ubuntu 18.04 : https://github.com/grafana/grafana/pull/38109#issuecomment-938656081
Should I also revert it in NixOS to stay in sync with upstream ?
