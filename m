From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.jebbs.plantuml: init at 2.17.4
Date: Wed, 21 Sep 2022 14:35:32 +0000
Message-ID: <192253.rc976593717@nixpkgs.nixlore.dev>
In-Reply-To: <192253.patch.5ca3d56bc156@nixpkgs.nixlore.dev>
References: <192253@nixpkgs.nixlore.dev> <192253.patch.5ca3d56bc156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192253#discussion_r976593717
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -17,6 +17,7 @@
>  , clojure-lsp
>  , alejandra
>  , millet
> +, plantuml

```suggestion
, plantuml
```

I understand this will work. But I find this pattern for a long file odd.

Maybe package should be extracted, like in: `jebbs.plantuml = callPackage ./jebbs.plantuml { };`

@jonringer Thoughts?
