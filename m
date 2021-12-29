From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.matklad.rust-analyzer: fix on Darwin
Date: Wed, 29 Dec 2021 10:22:08 +0000
Message-ID: <151608.c1002522119@nixpkgs.nixlore.dev>
In-Reply-To: <151608@nixpkgs.nixlore.dev>
References: <151608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151608#issuecomment-1002522119
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> huh, checked again and indeed, it's failing in sandbox :(

Darwin sandbox is always a bit tricky and sometimes half broken. The frameworks are missing anyway and this can be merged without it working in sandbox.
