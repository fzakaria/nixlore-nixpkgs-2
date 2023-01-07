From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-dotnet-module: avoid `/run/user` for downloading packages
Date: Sat, 07 Jan 2023 16:46:17 +0000
Message-ID: <209357.c1374537577@nixpkgs.nixlore.dev>
In-Reply-To: <209357@nixpkgs.nixlore.dev>
References: <209357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209357#issuecomment-1374537577
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Done. Now `TMPDIR` is  unset when `TMPDIR == /run/user/*`.
This should cover the most important use cases.
