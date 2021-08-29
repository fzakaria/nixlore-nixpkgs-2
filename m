From: "sefidel" <sefidel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lite-xl: init at 2.0.1
Date: Sun, 29 Aug 2021 14:05:12 +0000
Message-ID: <136095.rc698021665@nixpkgs.nixlore.dev>
In-Reply-To: <136095.rc698019240@nixpkgs.nixlore.dev>
References: <136095@nixpkgs.nixlore.dev> <136095.rc698019240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136095#discussion_r698021665
X-GitHub-Login: sefidel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/lite-xl/default.nix b/pkgs/applications/editors/lite-xl/default.nix
> @@ -0,0 +1,132 @@
> [...]
> +, agg
> +, ninja
> +, curl
> +, unzip
> +, writeScriptBin
> +}:
> +let
> +  build = writeScriptBin "build" ''

didn't knew that I could do full bash scripting on the buildPhase. fixing it now!
