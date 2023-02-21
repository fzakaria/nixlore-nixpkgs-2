From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] hardening flags: add `FORTIFY_SOURCE=3` support
Date: Tue, 21 Feb 2023 17:53:05 +0000
Message-ID: <212498.c1438882934@nixpkgs.nixlore.dev>
In-Reply-To: <212498@nixpkgs.nixlore.dev>
References: <212498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212498#issuecomment-1438882934
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Surprisingly `samba` also was broken by dropped `fortify` flag with very amusing linker failures. https://github.com/NixOS/nixpkgs/pull/217394 fixes `samba` as well.
