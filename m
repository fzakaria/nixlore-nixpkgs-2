From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tilt: 0.33.1 -> 0.33.3
Date: Mon, 31 Jul 2023 18:16:09 +0000
Message-ID: <245919.rc1279707932@nixpkgs.nixlore.dev>
In-Reply-To: <245919.patch.e84e4e46d5fb@nixpkgs.nixlore.dev>
References: <245919@nixpkgs.nixlore.dev> <245919.patch.e84e4e46d5fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245919#discussion_r1279707932
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/tilt/default.nix b/pkgs/applications/networking/cluster/tilt/default.nix
> @@ -5,13 +5,13 @@ buildGoModule rec {
> [...]
> -    owner  = "tilt-dev";
> -    repo   = pname;
> -    rev    = "v${version}";
> -    sha256 = "sha256-3CRE+gpifV3MHyKdiiHmGwGre0ne3IjheYH0r6NMKY8=";
> +    owner = "tilt-dev";
> +    repo  = pname;
> +    rev   = "v${version}";
> +    hash  = "sha256-TNZE335tH50E96yJzD26U+JbVxjU746Wa/8YDGHFeto=";

```suggestion
    owner = "tilt-dev";
    repo = pname;
    rev = "v${version}";
    hash = "sha256-TNZE335tH50E96yJzD26U+JbVxjU746Wa/8YDGHFeto=";
```
