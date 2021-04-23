From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fail2ban cannot find ipset binary
Date: Fri, 23 Apr 2021 14:13:28 +0000
Message-ID: <120338.c825688040@nixpkgs.nixlore.dev>
In-Reply-To: <120338@nixpkgs.nixlore.dev>
References: <120338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120338#issuecomment-825688040
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

unstable has ipset 7.11, 20.03 has ipset 7.5, 20.09 has ipset 7.6. all of those should be protocol version 7 and thus work with the v6 actions i think?
