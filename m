From: "Necoro" <Necoro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: munin should not pull in Ruby, Python and Java unconditionally
Date: Sat, 22 Apr 2023 17:36:17 +0000
Message-ID: <227366.c1518713672@nixpkgs.nixlore.dev>
In-Reply-To: <227366@nixpkgs.nixlore.dev>
References: <227366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227366#issuecomment-1518713672
X-GitHub-Login: Necoro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As long as the out-of-the-box experience is good (no broken plugins by default)

What do you mean by this? Munin expects plugins to be explicitly installed in `/etc/munin/plugins.d`. For each of the plugins, it is the admins responsibility to check their requirements and ensure they are installed (except for the runtime, often they require certain tools or perl packages to be around).
