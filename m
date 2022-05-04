From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluez: install gatttool too
Date: Wed, 04 May 2022 09:49:13 +0000
Message-ID: <169925.c1117124064@nixpkgs.nixlore.dev>
In-Reply-To: <169925@nixpkgs.nixlore.dev>
References: <169925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169925#issuecomment-1117124064
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note gattool is deprecated and will be removed from upstream at some point

We could install deprecated tools in a separate output or put them behind a enableDeprecated
https://src.fedoraproject.org/rpms/bluez/blob/rawhide/f/bluez.spec
