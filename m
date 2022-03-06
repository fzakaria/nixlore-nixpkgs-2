From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] minidlna: 1.3.0 -> 1.3.1
Date: Sun, 06 Mar 2022 12:48:52 +0000
Message-ID: <162992.c1059956905@nixpkgs.nixlore.dev>
In-Reply-To: <162992@nixpkgs.nixlore.dev>
References: <162992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162992#issuecomment-1059956905
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`curl --fail http://$(getent hosts server | head -n1 | cut -f 1 -d ' '):8200/` succeeds for `server` but for `localhost` my guess is it's giving us an ipv6 address and I don't know if we can stop that with `getent`. `host` could be the answer...
