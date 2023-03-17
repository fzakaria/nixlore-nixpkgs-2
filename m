From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Portunus doesn't just listen on localhost in NixOS
Date: Fri, 17 Mar 2023 15:57:56 +0000
Message-ID: <221678.c1474054329@nixpkgs.nixlore.dev>
In-Reply-To: <221678@nixpkgs.nixlore.dev>
References: <221678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221678#issuecomment-1474054329
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But this is inaccurate, it listens on *:8080, which is a potential security issue.

Not in the NixOS default configuration where the firewall closes the port. Nevertheless we should change it to localohost as done in #221684

> NOTE: I haven't looked at the ldap sockets in this issue, but there they are too.

and afaik they need to listen on everything because we don't proxy them.
