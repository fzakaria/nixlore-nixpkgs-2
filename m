From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vscode-with-extensions: allow extensions from user home
Date: Sat, 18 Dec 2021 17:43:10 +0000
Message-ID: <151219.rc771848417@nixpkgs.nixlore.dev>
In-Reply-To: <151219.patch.e6162e4ecb19@nixpkgs.nixlore.dev>
References: <151219@nixpkgs.nixlore.dev> <151219.patch.e6162e4ecb19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151219#discussion_r771848417
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/with-extensions.nix b/pkgs/applications/editors/vscode/with-extensions.nix
> @@ -1,86 +1,112 @@
> [...]
> -      ~~~
> +  # Concise version from the vscode market place when not available in the default set.
> +  ++ vscode-utils.extensionsFromVscodeMarketplace [
> +  {
> +  name = "code-runner";
> +  publisher = "formulahendry";
> +  version = "0.6.33";
> +  sha256 = "166ia73vrcl5c9hm4q1a73qdn56m0jc7flfsk5p5q41na9f10lb0";

Please restore the formatting.
