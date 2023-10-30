From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mathmod: init at 11.1-unstable-2024-01-26
Date: Mon, 30 Oct 2023 21:29:15 +0000
Message-ID: <254623.rc1376822851@nixpkgs.nixlore.dev>
In-Reply-To: <254623.patch.24d00917fb54@nixpkgs.nixlore.dev>
References: <254623@nixpkgs.nixlore.dev> <254623.patch.24d00917fb54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254623#discussion_r1376822851
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/mathmod/default.nix b/pkgs/applications/science/math/mathmod/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  '';
> +
> +  nativeBuildInputs = [ qmake ];
> +
> +  meta = {
> +    description = "A mathematical modelling software";
> +    homepage = "https://github.com/parisolab/mathmod";
> +    license = lib.licenses.gpl2Only;

```suggestion
    license = lib.licenses.gpl2Plus;
```
See e.g. https://github.com/parisolab/mathmod/blob/efcf329723cb1c5b836e1dd7edb76d67e81f5dbb/main.cpp#L5-L8
