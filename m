From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.vadimcn.vscode-lldb: init at 1.5.3
Date: Tue, 22 Sep 2020 08:43:54 +0000
Message-ID: <91250.rc492568817@nixpkgs.nixlore.dev>
In-Reply-To: <91250.patch.1f7e5e02703f@nixpkgs.nixlore.dev>
References: <91250@nixpkgs.nixlore.dev> <91250.patch.1f7e5e02703f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91250#discussion_r492568817
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/vscode-lldb/default.nix b/pkgs/misc/vscode-extensions/vscode-lldb/default.nix
> @@ -0,0 +1,106 @@
> [...]
> +}:
> +assert lib.versionAtLeast python3.version "3.5";
> +let
> +  publisher = "vadimcn";
> +  name = "vscode-lldb";
> +  version = "1.5.3";
> +
> +  dylibExt = stdenv.hostPlatform.extensions.sharedLibrary;

This looks like an unused variable, is it possible to remove it?
