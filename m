From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onlykey-agent: init at 1.0.2
Date: Sat, 21 Aug 2021 17:40:28 +0000
Message-ID: <134764.rc693381587@nixpkgs.nixlore.dev>
In-Reply-To: <134764.patch.8b8cd493ef8e@nixpkgs.nixlore.dev>
References: <134764@nixpkgs.nixlore.dev> <134764.patch.8b8cd493ef8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134764#discussion_r693381587
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/onlykey-agent/default.nix b/pkgs/tools/security/onlykey-agent/default.nix
> @@ -0,0 +1,61 @@
> +{ lib
> +, python3Packages

should use python3 instead as that's what exists at the `pkgs` package scope.

Also, overriding python packages currently returns an interpreter
