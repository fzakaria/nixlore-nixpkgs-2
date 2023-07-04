From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] csharp-ls: init at 0.8.0
Date: Tue, 04 Jul 2023 09:52:02 +0000
Message-ID: <241185.rc1251794094@nixpkgs.nixlore.dev>
In-Reply-To: <241185.rc1251757465@nixpkgs.nixlore.dev>
References: <241185@nixpkgs.nixlore.dev> <241185.rc1251757465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241185#discussion_r1251794094
X-GitHub-Login: GaetanLepage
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

Should I create a PR for this ? (I don't mind doing so)
