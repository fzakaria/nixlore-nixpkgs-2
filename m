From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.unittestCheckHook: init
Date: Sat, 13 Aug 2022 03:41:31 +0000
Message-ID: <185430.rc945052740@nixpkgs.nixlore.dev>
In-Reply-To: <185430.rc941586634@nixpkgs.nixlore.dev>
References: <185430@nixpkgs.nixlore.dev> <185430.rc941586634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185430#discussion_r945052740
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -734,6 +734,24 @@ work in any of the formats supported by `buildPythonPackage` currently,
> [...]
> +
> +```
> +  checkInputs = [ unittestCheckHook ];
> +
> +  unittestFlags = [ "-s" "tests" "-v" ];
> +```
> +
> +translates to:

Done.
