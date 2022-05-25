From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: can't launch pgadmin4 on master
Date: Wed, 25 May 2022 16:58:19 +0000
Message-ID: <169322.c1137556514@nixpkgs.nixlore.dev>
In-Reply-To: <169322@nixpkgs.nixlore.dev>
References: <169322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169322#issuecomment-1137556514
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've created the /etc/pgadmin/config_system.py and it seems to take it into account since it triggers errors when badly formatted but I can't manage to disable SERVER_MODE (setting it to None or False accomplishes nothing).

reading https://www.pgadmin.org/docs/pgadmin4/6.9/desktop_deployment.html#desktop-runtime-standalone-application it seems like the packaging should contain something that can be run in desktop mode without any pyuthon overrides (no critique, just trying to understand how it works).
