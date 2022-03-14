From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evince: respect global dbusSupport flag
Date: Mon, 14 Mar 2022 23:09:11 +0000
Message-ID: <164157.c1067388799@nixpkgs.nixlore.dev>
In-Reply-To: <164157@nixpkgs.nixlore.dev>
References: <164157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164157#issuecomment-1067388799
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps, but it has attack surface implications.

Looking at the [source code](https://gitlab.gnome.org/search?search=ENABLE_DBUS&group_id=8&project_id=1542&scope=&search_code=true&snippets=false&repository_ref=main&nav_source=navbar), I really would not worry about that. The attack surface of the D-Bus API is also trivial. Especially compared to the many C libraries that parse various file formats, all without any sandboxing.

> Digging through the evince build machinery to figure out exactly what causes this spooky-action-at-a-distance would require significant effort. I would expend that effort if the devdocs problem were the only obstacle to this being merged.

Could you share the error message?
