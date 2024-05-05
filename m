From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gpg: DBG: chan_4 [pinentry to agent_genkey] <- ERR 67108949 No pinentry <GPG Agent>
Date: Sun, 05 May 2024 22:48:42 +0000
Message-ID: <210375.c2094980326@nixpkgs.nixlore.dev>
In-Reply-To: <210375@nixpkgs.nixlore.dev>
References: <210375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210375#issuecomment-2094980326
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `gpg --pinentry-mode loopback`

@brodul Finally, thank you!

This whole GPG stuff is just way too complicated, and not getting better. Mandatory agent daemons with GPG 2, non-working password entries on headless servers ... why can't they just make a simple CLI program that asks for the password and does the job?
