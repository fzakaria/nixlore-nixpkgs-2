From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] UEFI cross: don't overthink it
Date: Wed, 26 Apr 2023 20:24:17 +0000
Message-ID: <228374.c1524001147@nixpkgs.nixlore.dev>
In-Reply-To: <228374@nixpkgs.nixlore.dev>
References: <228374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228374#issuecomment-1524001147
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is the plan to get `rustc` to (when using `lld-link`) emit UNIX style command line args for Windows targets so we don't have to rework `cc-wrapper`/`ld-wrapper`?

The plan is to get rustc to not use `lld-link`, but rather `ld.lld`, like on every other target we support.
