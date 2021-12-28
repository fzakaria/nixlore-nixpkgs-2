From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/logrotate: enable multiple paths per entry
Date: Tue, 28 Dec 2021 23:52:06 +0000
Message-ID: <152223.c1002325875@nixpkgs.nixlore.dev>
In-Reply-To: <152223@nixpkgs.nixlore.dev>
References: <152223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152223#issuecomment-1002325875
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Because of `/var/log/{wtmp,btmp}` existing by default and growing indefinitely over time, there's a case to be made about enabling `services.logrotate.enable` by default.

It is a good point... but I think [erasing your darlings](https://grahamc.com/blog/erase-your-darlings) is so trendy in our community you might get push back on that :smile:

Might be worth pulling in some other opinions on that. I [mentioned](https://discourse.nixos.org/t/nixos-19-03-feature-freeze/1950/6?u=aanderse) that our distro doesn't use `logrotate` enough a **long** time ago and did some initial work on the problem, but never took it very far.
