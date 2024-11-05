From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prism-model-checker: init at 4.8.1
Date: Tue, 05 Nov 2024 20:37:00 +0000
Message-ID: <237540.rc1829970647@nixpkgs.nixlore.dev>
In-Reply-To: <237540.r2416641702@nixpkgs.nixlore.dev>
References: <237540@nixpkgs.nixlore.dev> <237540.r2416641702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237540#discussion_r1829970647
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prism-model-checker-unwrapped/package.nix b/pkgs/by-name/pr/prism-model-checker-unwrapped/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  dirname = "prism-model-checker${version}";
> +
> +  src = fetchFromGitHub {
> +    owner = "prismmodelchecker";
> +    repo = "prism";
> +    rev = "v4.8.1";
> +    sha256 = "sha256-igFRIjPfx0BFpQjaW/vgMEnH2HLC06aL3IMHh+ELB6U=";

```suggestion
    hash = "sha256-igFRIjPfx0BFpQjaW/vgMEnH2HLC06aL3IMHh+ELB6U=";
```
