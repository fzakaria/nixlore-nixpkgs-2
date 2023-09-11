From: "hpfr" <hpfr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isync: Disable the XOAUTH2 support by default as it caused regressions
Date: Mon, 11 Sep 2023 03:45:38 +0000
Message-ID: <235959.c1713114265@nixpkgs.nixlore.dev>
In-Reply-To: <235959@nixpkgs.nixlore.dev>
References: <235959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235959#issuecomment-1713114265
X-GitHub-Login: hpfr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm https://github.com/NixOS/nixpkgs/pull/235959#issuecomment-1630159392 fixes the issue originally reported in https://github.com/NixOS/nixpkgs/pull/235148#issuecomment-1575645213 where mbsync cannot use PLAIN auth with servers advertising XOAUTH2 (meaning the fix allows simultaneous use of PLAIN and XOAUTH2 for different accounts). If that can be applied to Nixpkgs, we can probably default the flag to enabled again for the benefits described in https://github.com/NixOS/nixpkgs/pull/235148#issuecomment-1569964765.
