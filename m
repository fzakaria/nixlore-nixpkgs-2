From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmPackages: add node packages
Date: Sun, 12 Dec 2021 18:10:46 +0000
Message-ID: <101484.rc767308872@nixpkgs.nixlore.dev>
In-Reply-To: <101484.rc767134808@nixpkgs.nixlore.dev>
References: <101484@nixpkgs.nixlore.dev> <101484.rc767134808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101484#discussion_r767308872
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/packages/node-packages.json b/pkgs/development/compilers/elm/packages/node-packages.json
> @@ -9,5 +9,7 @@
>      "elm-verify-examples",
>      "elm-xref",
>      "create-elm-app",
> -    "elm-optimize-level-2"
> +    "elm-optimize-level-2",

just cleaning up old PRs. This one went under the carpet since no committer spotted it. Since then elm-optimize-level-2 was added. This adds elm-git-install https://github.com/NixOS/nixpkgs/pull/150458. That means `elm-install` is the only package from this PR which is not merged. I wonder - do you still want to include it in nixpkgs?
