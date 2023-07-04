From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] csharp-ls: init at 0.8.0
Date: Tue, 04 Jul 2023 09:25:34 +0000
Message-ID: <241185.rc1251757465@nixpkgs.nixlore.dev>
In-Reply-To: <241185.patch.2040b2c382f6@nixpkgs.nixlore.dev>
References: <241185@nixpkgs.nixlore.dev> <241185.patch.2040b2c382f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241185#discussion_r1251757465
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/language-servers/csharp-ls/default.nix b/pkgs/development/tools/language-servers/csharp-ls/default.nix
> @@ -0,0 +1,26 @@
> +{ lib
> +, buildDotnetGlobalTool
> +, dotnetCorePackages
> +}:
> +let
> +  inherit (dotnetCorePackages) sdk_7_0;

This let in is not that useful. Either we write sdk_7_0 to a variable that stays static or we can inline it.
