From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coqPackages: doc
Date: Sun, 10 Jan 2021 13:36:40 +0000
Message-ID: <108937.rc554568845@nixpkgs.nixlore.dev>
In-Reply-To: <108937.patch.b4dfa6ca0e85@nixpkgs.nixlore.dev>
References: <108937@nixpkgs.nixlore.dev> <108937.patch.b4dfa6ca0e85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108937#discussion_r554568845
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/coq.section.md b/doc/languages-frameworks/coq.section.md
> @@ -3,37 +3,37 @@
>  ## Coq derivation: `coq`
>  
>  The Coq derivation is overridable through the `coq.override overrides`, where overrides is an attribute set which contains the arguments to override. We recommend overriding either of the following
> -+ `version` (optional, defaults to the latest version of Coq selected for nixpkgs, see `pkgs/top-level/coq-packages` to witness this choice), which follows the conventions explained in the `coqPackages` section below,

You would likely need an empty line between the paragraph and the list item. This is why I prefer Docbook over Markdown :laughing:
