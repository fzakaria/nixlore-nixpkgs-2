From: "johnjameswhitman" <johnjameswhitman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] todoman: disable failing test and unmark broken for darwin
Date: Thu, 09 Jun 2022 01:24:36 +0000
Message-ID: <176956.rc892991309@nixpkgs.nixlore.dev>
In-Reply-To: <176956.patch.5ad7773cdac7@nixpkgs.nixlore.dev>
References: <176956@nixpkgs.nixlore.dev> <176956.patch.5ad7773cdac7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176956#discussion_r892991309
X-GitHub-Login: johnjameswhitman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/todoman/default.nix b/pkgs/applications/office/todoman/default.nix
> @@ -67,6 +67,7 @@ buildPythonApplication rec {
>      "test_default_command"
>      "test_main"
>      "test_missing_cache_dir"
> +    "test_sorting_fields"

Should we only do this if the tests are running on darwin?
