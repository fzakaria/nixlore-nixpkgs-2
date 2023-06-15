From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] byobu: add `gettext` to nativeBuildInputs
Date: Thu, 15 Jun 2023 08:26:39 +0000
Message-ID: <237406.c1592597289@nixpkgs.nixlore.dev>
In-Reply-To: <237406@nixpkgs.nixlore.dev>
References: <237406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237406#issuecomment-1592597289
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Double checked the build output, and it seems that `perl` maybe still required as a `buildInputs`, since the shebang of `lib/byobu/include/notify_osd` is `#!/usr/bin/perl` (and there's another reference of perl in `lib/byobu/include/mondrian`, which has to be manually patched)
