From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chipsec: 1.5.1 -> 1.6.1
Date: Tue, 30 Mar 2021 10:43:33 +0000
Message-ID: <117624.rc603984923@nixpkgs.nixlore.dev>
In-Reply-To: <117624.rc602952355@nixpkgs.nixlore.dev>
References: <117624@nixpkgs.nixlore.dev> <117624.rc602952355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117624#discussion_r603984923
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/chipsec/default.nix b/pkgs/tools/security/chipsec/default.nix
> @@ -1,29 +1,40 @@
> [...]
> +, kernel ? null
> +, libelf
> +, nasm
> +, python3
> +, withDriver ? false
> +}:
> +
> +python3.pkgs.buildPythonApplication rec {

Oh I see, and it's quite commonly used as well.
https://sourcegraph.com/search?q=repo:%5Egithub%5C.com/NixOS/nixpkgs%24+python3.pkgs&patternType=literal
