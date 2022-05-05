From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.textual: 0.1.15 -> 0.1.18, rich-cli: 1.5.1 -> 1.7.0
Date: Thu, 05 May 2022 06:06:30 +0000
Message-ID: <171533.c1118206119@nixpkgs.nixlore.dev>
In-Reply-To: <171533@nixpkgs.nixlore.dev>
References: <171533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171533#issuecomment-1118206119
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Rich, textual and rich-cli should all be updated at the same time to avoid builds breaking.

Agreed, unfortunately did the update of `rich` to 12.3.0 went to `staging`. This causing the build failure now. 

I relaxed the constraint of `rich` for now but this change could be reverted if the updates are done together.
