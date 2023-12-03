From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hedgedoc: refactor to reduce option count
Date: Sun, 03 Dec 2023 20:27:43 +0000
Message-ID: <244941.c1837590698@nixpkgs.nixlore.dev>
In-Reply-To: <244941@nixpkgs.nixlore.dev>
References: <244941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244941#issuecomment-1837590698
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I might suggest that upstream do the same to prevent others being put in this situation.

We don't need to hastily revert everything, just that portion.

Is you sqlite in the default location? hedgedoc should then be able to read that. Also we can probably get the path from the settings, too.
