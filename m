From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openfortigui: init at 0.9.8-1
Date: Wed, 23 Oct 2024 07:10:50 +0000
Message-ID: <214308.rc1812023008@nixpkgs.nixlore.dev>
In-Reply-To: <214308.patch.aa8bfd15064d@nixpkgs.nixlore.dev>
References: <214308@nixpkgs.nixlore.dev> <214308.patch.aa8bfd15064d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214308#discussion_r1812023008
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/openfortigui/default.nix b/pkgs/applications/networking/openfortigui/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +stdenv.mkDerivation rec {
> +    pname = "openfortigui";
> +    version = "0.9.8-1";
> +
> +    src = fetchgit {
> +        url = "https://github.com/theinvisible/openfortigui.git";
> +        rev = "v${version}";
> +        sha256 = "sha256-Lbc/SKrGx2DbIfhtqWnS81RVc1EMz8NnYEvULuL9J50=";

```suggestion
        hash = "sha256-E2wGuGwXrautQsd5Nf6xpsOuQa6CvONbWGKCEBBe5P8=";
```
