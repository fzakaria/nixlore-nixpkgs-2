From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grafana: fix assertions leaking into YAML
Date: Fri, 07 Apr 2023 09:44:44 +0000
Message-ID: <224891.c1500127456@nixpkgs.nixlore.dev>
In-Reply-To: <224891@nixpkgs.nixlore.dev>
References: <224891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224891#issuecomment-1500127456
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IMHO it would be nicer to fix this rather than silently removing it. Especially considering that nobody seems to have gotten a warning.

It would be, yeah. But I've spent some time digging into it and haven't really found a way to fix it. Assertions in submodules are kinda weird.
