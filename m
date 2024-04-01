From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unlocking ZFS volume in a non-interactive SSH session in `initrd` doesn't work
Date: Mon, 01 Apr 2024 18:37:02 +0000
Message-ID: <100417.c2030327473@nixpkgs.nixlore.dev>
In-Reply-To: <100417@nixpkgs.nixlore.dev>
References: <100417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100417#issuecomment-2030327473
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Scripted initrd networking will be dropped in https://github.com/NixOS/nixpkgs/pull/287043 (and scripted initrd later on), so this use-case will become unsupported soonish. Hence, closing this as won't fix.
