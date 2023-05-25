From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] takethetime: fetch from PyPI and disable checks
Date: Thu, 25 May 2023 19:52:14 +0000
Message-ID: <233694.rc1205946295@nixpkgs.nixlore.dev>
In-Reply-To: <233694.rc1205942792@nixpkgs.nixlore.dev>
References: <233694@nixpkgs.nixlore.dev> <233694.rc1205942792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233694#discussion_r1205946295
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/takethetime/default.nix b/pkgs/development/python-modules/takethetime/default.nix
> @@ -25,13 +25,6 @@ buildPythonPackage {

Those are the only two tests, so I think we could remove `pytestCheckHook` entirely and just rely on `pythonImportsCheck`? Although, in that case, we may just go back to fetching from PyPI?
