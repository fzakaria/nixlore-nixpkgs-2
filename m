From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.devpi-*: updates & broken test
Date: Sun, 13 Dec 2026 17:19:27 +0000
Message-ID: <584100.rc4905246148@nixpkgs.nixlore.dev>
In-Reply-To: <584100.patch.c34f213738c1@nixpkgs.nixlore.dev>
References: <584100@nixpkgs.nixlore.dev> <584100.patch.c34f213738c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584100#discussion_r4905246148
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213171927.lLhGR1Bs7XkCRXtM2Oy_1_8ELMubS2P2WNl5PCuWcPw@z>

> diff --git a/pkgs/development/python-modules/devpi-ldap/default.nix b/pkgs/development/python-modules/devpi-ldap/default.nix
> @@ -56,8 +56,6 @@ buildPythonPackage (finalAttrs: {
>  
>    pythonImportsCheck = [ "devpi_ldap" ];

Looks good. No `skipBulkUpdate` because the repo isn't a monorepo in this case.
