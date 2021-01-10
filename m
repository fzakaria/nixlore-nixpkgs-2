From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vscode-extensions.vadimcn.vscode-lldb: 1.5.3 -> 1.6.1 and refactor
Date: Sun, 10 Jan 2021 11:12:28 +0000
Message-ID: <101179.rc554551343@nixpkgs.nixlore.dev>
In-Reply-To: <101179.patch.c5a82fbadbc7@nixpkgs.nixlore.dev>
References: <101179@nixpkgs.nixlore.dev> <101179.patch.c5a82fbadbc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101179#discussion_r554551343
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/vscode-lldb/default.nix b/pkgs/misc/vscode-extensions/vscode-lldb/default.nix
> @@ -1,28 +1,27 @@
> [...]
>    publisher = "vadimcn";
> -  name = "vscode-lldb";
> -  version = "1.5.3";
> -
> -  dylibExt = stdenv.hostPlatform.extensions.sharedLibrary;
> +  pname = "vscode-lldb";
> +  version = "1.6.1";
> +  sha256 = "sha256-mi+AeHg9zO0vjF0OZCufPkliInqxTvDGV350wqAwe90=";

```suggestion
```
