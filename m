From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] remnote: refactor
Date: Sat, 26 Aug 2023 14:13:28 +0000
Message-ID: <251546.rc1306443351@nixpkgs.nixlore.dev>
In-Reply-To: <251546.patch.d09003c93aa5@nixpkgs.nixlore.dev>
References: <251546@nixpkgs.nixlore.dev> <251546.patch.d09003c93aa5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251546#discussion_r1306443351
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/remnote/default.nix b/pkgs/applications/misc/remnote/default.nix
> @@ -1,14 +1,45 @@
> [...]
> +    desktopName = "RemNote";
> +    comment = "Spaced Repetition";
> +    icon = "remnote";
> +    exec = "remnote %u";
> +    categories = [ "Office" ];
> +    mimeTypes = [ "x-scheme-handler/remnote" "x-scheme-handler/rn" ];
> +  };
> +in

Why aren't these variables inline in the `mkDerivation` call attributes?
