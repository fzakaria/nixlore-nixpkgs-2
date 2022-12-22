From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: 108.0.5359.124 -> 108.0.5359.124
Date: Thu, 22 Dec 2022 21:34:01 +0000
Message-ID: <207185.c1363369959@nixpkgs.nixlore.dev>
In-Reply-To: <207185@nixpkgs.nixlore.dev>
References: <207185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207185#issuecomment-1363369959
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We'll probably have to add Chromium to the `Skiplist` or fix/remove `passthru.UpdateScript` if the bot tries to update Chromium more often (this seems to be the first time that happened).
