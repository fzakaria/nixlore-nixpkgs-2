From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] `_module.specialArgs` + unit test for nixos/documentation module
Date: Fri, 15 Jul 2022 18:00:19 +0000
Message-ID: <181222.c1185775177@nixpkgs.nixlore.dev>
In-Reply-To: <181222@nixpkgs.nixlore.dev>
References: <181222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181222#issuecomment-1185775177
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is `nixos/modules/misc/documentation/test-dummy.chapter.xml` supposed to be empty?

Yes. It's not something I'm testing, but I had to add a file because without any `meta.doc` definitions, the documentation module would fail. Ideally that could be fixed, but this PR has plenty scope creep as it is.
