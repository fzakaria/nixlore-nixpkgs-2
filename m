From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/6]_ocamlPackages.base64:_3.2.0_=E2=86=92_3.4.0?=
Date: Thu, 29 Oct 2020 13:23:12 +0000
Message-ID: <101995.c718749088@nixpkgs.nixlore.dev>
In-Reply-To: <101995@nixpkgs.nixlore.dev>
References: <101995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101995#issuecomment-718749088
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The failure on macOS seems unrelated to this PR.
> 
> Nonetheless, should tests of curly be disabled on that platform?

I don't know if it is curly directly or the test before it. I think it fails because of the sandbox. I think those tests should be disabled on darwin to make this package sandbox friendly.
