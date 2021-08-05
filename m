From: "dpausp" <dpausp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] discourseAllPlugins: init discourse-checklist, discourse-data-explorer, discourse-migratepassword
Date: Thu, 05 Aug 2021 16:53:23 +0000
Message-ID: <132470.r723588451@nixpkgs.nixlore.dev>
In-Reply-To: <132470@nixpkgs.nixlore.dev>
References: <132470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132470#pullrequestreview-723588451
X-GitHub-Login: dpausp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Great, I wanted the checklist plugin too. Didn't know about data-explorer before but it looks helpful!

Can confirm that discourse-checklist and discourse-data-explorer work as expected (tested with Discourse 2.8.0.beta4 on 21.05). I didn't check the functionality of discourse-migratepassword but it loads correctly and appears in the admin settings.

The new plugins should be added to [update.py](https://github.com/NixOS/nixpkgs/blob/9207d0909e6ff00912081c1571437f715d7ed41e/pkgs/servers/web-apps/discourse/update.py#L190). discourse-calendar is also missing there.
