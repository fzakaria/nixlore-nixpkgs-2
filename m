From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evince: respect global dbusSupport flag
Date: Mon, 14 Mar 2022 22:46:40 +0000
Message-ID: <164157.c1067376007@nixpkgs.nixlore.dev>
In-Reply-To: <164157@nixpkgs.nixlore.dev>
References: <164157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164157#issuecomment-1067376007
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> and `dbus` is a pretty tiny dependency anyway.

Perhaps, but it has attack surface implications.

> The explanation of devdocs disabling is unsatisfactory too.

I agree.

Digging through the evince build machinery to figure out exactly what causes this spooky-action-at-a-distance would require significant effort.  I would expend that effort if the devdocs problem were the only obstacle to this being merged.
