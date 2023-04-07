From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pip-audit: 2.4.12 -> 2.5.4
Date: Fri, 07 Apr 2023 21:28:31 +0000
Message-ID: <224590.rc1160975978@nixpkgs.nixlore.dev>
In-Reply-To: <224590.rc1160969151@nixpkgs.nixlore.dev>
References: <224590@nixpkgs.nixlore.dev> <224590.rc1160969151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224590#discussion_r1160975978
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pip-audit/default.nix b/pkgs/development/tools/pip-audit/default.nix
> @@ -43,13 +40,11 @@ buildPythonApplication rec {
>      cachecontrol
>      cyclonedx-python-lib
>      html5lib
> -    lockfile

Fixed, I committed the wrong change.
