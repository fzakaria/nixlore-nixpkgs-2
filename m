From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages: fix builds on x86_64-darwin
Date: Fri, 30 Sep 2022 15:38:38 +0000
Message-ID: <193533.c1263729239@nixpkgs.nixlore.dev>
In-Reply-To: <193533@nixpkgs.nixlore.dev>
References: <193533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193533#issuecomment-1263729239
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, I'm assuming a PR to patch Node.js to avoid the need for xcbuild would have to go to staging, since touching `nodejs` makes quite a few rebuilds (~1k on x86_64-linux alone) even if it is a low-risk change?

Yes, sounds like `staging` to me.  (Doesn't sound urgent, like security fixes.)
