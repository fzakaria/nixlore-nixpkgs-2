From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cve-bin-tool: 3.0 -> 3.1.1
Date: Tue, 21 Jun 2022 09:48:06 +0000
Message-ID: <178406.rc902405932@nixpkgs.nixlore.dev>
In-Reply-To: <178406.rc902389438@nixpkgs.nixlore.dev>
References: <178406@nixpkgs.nixlore.dev> <178406.rc902389438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178406#discussion_r902405932
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/cve-bin-tool/default.nix b/pkgs/tools/security/cve-bin-tool/default.nix
> @@ -47,6 +48,7 @@ buildPythonApplication rec {
>      pytest-xdist
>      pytest-cov
>      pytest-asyncio
> +    pytest-mock

We should fix that right now to not draw in test programs at runtime. We also do not need to wait for any upstream PR, just patch it with postPatch.
