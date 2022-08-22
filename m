From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wolfram-engine: 13.0.1 -> 13.1.0
Date: Mon, 22 Aug 2022 08:50:20 +0000
Message-ID: <187334.rc951176834@nixpkgs.nixlore.dev>
In-Reply-To: <187334.rc950772875@nixpkgs.nixlore.dev>
References: <187334@nixpkgs.nixlore.dev> <187334.rc950772875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187334#discussion_r951176834
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/wolfram-engine/l10ns.nix b/pkgs/applications/science/math/wolfram-engine/l10ns.nix
> @@ -7,6 +7,13 @@
> [...]
> +      lang = "en";
> +      language = "English";
> +      sha256 = "1659kyp38a8xknic95pynx9fsgn96i8jn9lnk89pc8n6vydw1460";
> +      installer = "WolframEngine_13.1.0_LINUX.sh";
> +    }
>      {
>        version = "13.0.1";
>        lang = "en";

So are we collecting all versions going forward or what is the plan? Usually we try to keep as few versions possible.
