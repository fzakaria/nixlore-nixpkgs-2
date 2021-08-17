From: "LEXUGE" <LEXUGE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The smartdns module should not write files to /etc
Date: Tue, 17 Aug 2021 01:26:02 +0000
Message-ID: <134303.c899924148@nixpkgs.nixlore.dev>
In-Reply-To: <134303@nixpkgs.nixlore.dev>
References: <134303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/134303#issuecomment-899924148
X-GitHub-Login: LEXUGE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A side note that's not relevant to this issue:
> I don't know why is there a "bindPort" option when its functionality is already covered by the settings option. Maybe we should deprecate it and eventually remove it.

That was originally determined by myself as I felt `bindPort` is kinda essential for the software to be start and running. However, I do agree that removing it will make the module more aesthetic.
