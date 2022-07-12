From: "SohamG" <SohamG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] realmd: init
Date: Tue, 12 Jul 2022 17:08:37 +0000
Message-ID: <181145.c1182024454@nixpkgs.nixlore.dev>
In-Reply-To: <181145@nixpkgs.nixlore.dev>
References: <181145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181145#issuecomment-1182024454
X-GitHub-Login: SohamG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[This](https://freedesktop.org/software/realmd/docs/realmd-conf.html) suggests that /lib has the "default" config and `/etc/realmd.conf` has the user override. I don't know if we want to maintain both of these necessarily? Perhaps we only generate ONE of them that has all required configs (aka the nixified paths and user override settings)?
