From: "olebedev" <olebedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bkyml: init at 1.4.3
Date: Tue, 18 May 2021 00:39:50 +0000
Message-ID: <122958.rc633953014@nixpkgs.nixlore.dev>
In-Reply-To: <122958.rc633699819@nixpkgs.nixlore.dev>
References: <122958@nixpkgs.nixlore.dev> <122958.rc633699819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122958#discussion_r633953014
X-GitHub-Login: olebedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/bkyml/default.nix b/pkgs/tools/misc/bkyml/default.nix
> @@ -0,0 +1,39 @@
> +{ lib
> +, python3
> +}:
> +
> +with python3.pkgs; buildPythonApplication rec {

I found that `with python3.pkgs; buildPythonApplication rec {` is [being used](https://github.com/NixOS/nixpkgs/search?q=python3.pkgs%3B+buildPythonApplication+rec+%7B) quite many times across the project this is why I used it. Can you please link to a style guide? Anyway, this is not a big deal, I am okay to change it if this will make someone happy. Done in f80ee2a please have a look.
