From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cc-wrapper: Allow user to override -target for clang
Date: Mon, 13 Jun 2022 20:23:28 +0000
Message-ID: <176152.c1154392100@nixpkgs.nixlore.dev>
In-Reply-To: <176152@nixpkgs.nixlore.dev>
References: <176152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176152#issuecomment-1154392100
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would tweak the names and make them consistent, but otherwise looks good!

Can you elaborate? I copied the naming scheme used in bintools-wrapper:
`add-darwin-ldflags-before.sh` -> `add-clang-cflags-before.sh`
`add-local-ldflags-before.sh` -> `add-local-cflags-before.sh`

Do you want me to prefix `-cflags` with `cc`?
