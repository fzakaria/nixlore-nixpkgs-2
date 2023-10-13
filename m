From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: substitute* should fail when `--replace` fails
Date: Fri, 13 Oct 2023 15:52:27 +0000
Message-ID: <248565.c1761740152@nixpkgs.nixlore.dev>
In-Reply-To: <248565@nixpkgs.nixlore.dev>
References: <248565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248565#issuecomment-1761740152
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think `--fail` and `--quiet` would be good flags.

In the PR above, i opted to deprecate `--replace` in favor of `--replace-fail` `--replace-warn` and `--replace-quiet`, since a `--fail`  and `--quiet` would not affect `--subst-var` and `--subst-var-by`.
