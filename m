From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] todoman: disable failing test and unmark broken for darwin
Date: Thu, 09 Jun 2022 04:37:01 +0000
Message-ID: <176956.rc893061290@nixpkgs.nixlore.dev>
In-Reply-To: <176956.rc892991309@nixpkgs.nixlore.dev>
References: <176956@nixpkgs.nixlore.dev> <176956.rc892991309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176956#discussion_r893061290
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/todoman/default.nix b/pkgs/applications/office/todoman/default.nix
> @@ -67,6 +67,7 @@ buildPythonApplication rec {
>      "test_default_command"
>      "test_main"
>      "test_missing_cache_dir"
> +    "test_sorting_fields"

Yes please, it never fails on z86_64-linux AFAICT
