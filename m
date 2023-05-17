From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubioath-flutter: fix build by relaxing python helper deps
Date: Wed, 17 May 2023 10:00:51 +0000
Message-ID: <232322.c1551104484@nixpkgs.nixlore.dev>
In-Reply-To: <232322@nixpkgs.nixlore.dev>
References: <232322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232322#issuecomment-1551104484
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you use `pythonRelaxDeps` please?

It doesn't work without changing the pname and version to something meaningless because the one used by this subproject is permanently pinned to 0.0.1 with some random name.

There's a separate PR against yubioath-flutter where we end up discussing this but I can't find it right now.

It's probably worth fixing pythonRelaxDeps to support this better at some point, though.
