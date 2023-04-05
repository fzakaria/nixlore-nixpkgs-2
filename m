From: "mrobbetts" <mrobbetts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bind: remove hard-coded `allow-query` config setting
Date: Wed, 05 Apr 2023 05:19:08 +0000
Message-ID: <221108.c1496931667@nixpkgs.nixlore.dev>
In-Reply-To: <221108@nixpkgs.nixlore.dev>
References: <221108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221108#issuecomment-1496931667
X-GitHub-Login: mrobbetts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti, would it be satisfactory to you to add _only_ `allow-query` to `bindZoneOptions`, while making it clear (with a comment or so) that it only exists there for backwards compatibility? Since, it doesn't really make sense for it to be there alone on its own merits, but we don't want to add all of its ~30 siblings.

(And, just to ask one last time: is it a hard pass from you on changing the behavior and just documenting it appropriately?)
