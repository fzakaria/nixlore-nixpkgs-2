From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [DRAFT] Add librewolf
Date: Wed, 01 Sep 2021 23:43:50 +0000
Message-ID: <136343.c910907604@nixpkgs.nixlore.dev>
In-Reply-To: <136343@nixpkgs.nixlore.dev>
References: <136343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136343#issuecomment-910907604
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nevermind. It seems that patch merely disables the extension, causing `chrome://pocket/content/Pocket.jsm` and such to return 404 - the built-in functionality to present pocket stuff on the new tab page persists.

Mildly horrifying that pocket is so deeply ingrained into the Firefox source, but that is not an issue with librewolf.
