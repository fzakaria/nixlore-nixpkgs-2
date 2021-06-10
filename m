From: "deviant" <deviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] obs-studio: add plugin wrapper
Date: Thu, 10 Jun 2021 18:42:30 +0000
Message-ID: <125308.c858896104@nixpkgs.nixlore.dev>
In-Reply-To: <125308@nixpkgs.nixlore.dev>
References: <125308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125308#issuecomment-858896104
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Will the plugins continue to work when linked to `~/.config/obs-studio/plugins/` or do they **have** to be added with `wrapOBS`?

No, they should continue to work just fine as-is. The environment variable is considered in addition to, not instead of, other plugin locations (see the patch linked in OP).
