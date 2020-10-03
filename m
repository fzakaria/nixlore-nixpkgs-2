From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] GNOME 3.38
Date: Sat, 03 Oct 2020 07:28:48 +0000
Message-ID: <98316.c703061198@nixpkgs.nixlore.dev>
In-Reply-To: <98316@nixpkgs.nixlore.dev>
References: <98316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98316#issuecomment-703061198
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If this patch won't be upstreamable, what would be the benefit?

The point is to be able to install files to `$out/etc` but be able to load them from `/etc`. Most distros do not have this problem since they install everything to FHS tree.

Alternative option would be to convince GDM to use `/share` for default config as it is more common to use `/etc` only for administrator’s configuration overrides these days but I am not sure if it is possible since some of the files in `/etc` are not config files but scripts, which are not trivially mergeable.
