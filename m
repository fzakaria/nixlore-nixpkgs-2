From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python310Packages.argilla: init at 1.8.0
Date: Tue, 06 Jun 2023 18:11:56 +0000
Message-ID: <235951.rc1220098145@nixpkgs.nixlore.dev>
In-Reply-To: <235951@nixpkgs.nixlore.dev>
References: <235951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235951#discussion_r1220098145
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unstructured/default.nix b/pkgs/development/python-modules/unstructured/default.nix
> @@ -0,0 +1,169 @@
> [...]
> +    markdown
> +    requests
> +    xlrd
> +    tabulate
> +  ];
> +
> +  passthru.optional-dependencies = {
> +    local-inference = [

That is one of several extras and this one only has one direct dependency. https://github.com/Unstructured-IO/unstructured/blob/main/requirements/local-inference.in
