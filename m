From: "zaninime" <zaninime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Obsidian: 1.0.3 -> 1.1.8
Date: Wed, 21 Dec 2022 20:16:25 +0000
Message-ID: <207111.rc1054806432@nixpkgs.nixlore.dev>
In-Reply-To: <207111.patch.ed7783aad6a2@nixpkgs.nixlore.dev>
References: <207111@nixpkgs.nixlore.dev> <207111.patch.ed7783aad6a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207111#discussion_r1054806432
X-GitHub-Login: zaninime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/obsidian/default.nix b/pkgs/applications/misc/obsidian/default.nix
> @@ -12,20 +12,20 @@
> [...]
>    inherit (stdenv.hostPlatform) system;
>    pname = "obsidian";
> -  version = "1.0.3";
> +  version = "1.1.8";
>    appname = "Obsidian";
>    meta = with lib; {
> -    description = "A powerful knowledge base that works on top of a local folder of plain text Markdown files";
> +    description = "A powerful and extensible knowledge base that works on top of your local folder of plain text files.";

Does not fit the contributing rules.
