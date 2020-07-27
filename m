From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: Mesa cache fix
Date: Mon, 27 Jul 2020 11:55:25 +0000
Message-ID: <93946.c664351988@nixpkgs.nixlore.dev>
In-Reply-To: <93946@nixpkgs.nixlore.dev>
References: <93946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93946#issuecomment-664351988
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this really related to #92807? Your case seems to differ since that issue was fixed by the update to Mesa 20.1.3 which didn't fix it for you. So you seem to be hitting another issue.

I'm not sure if it's the same problem everyone in that thread was having, but this comment mentions `ac_rtld error: !part->elf`, which I believe is caused by the cache collision:

https://github.com/NixOS/nixpkgs/issues/92807#issuecomment-657065751
