From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib/options/showOption: fix quoting of attr-names that are not identifiers
Date: Sun, 09 Oct 2022 08:15:17 +0000
Message-ID: <194035.c1272485553@nixpkgs.nixlore.dev>
In-Reply-To: <194035@nixpkgs.nixlore.dev>
References: <194035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194035#issuecomment-1272485553
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@infinisil I replaced the quotes within the xslt now with a `_` and it appears to work fine. Options like `services.listmonk.database.settings."app.notify_emails"` are also shown correctly quoted in the manual now :)
