From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hobbes: fix build
Date: Tue, 06 Jun 2023 15:26:27 +0000
Message-ID: <235801.rc1219861346@nixpkgs.nixlore.dev>
In-Reply-To: <235801.patch.6913733c577f@nixpkgs.nixlore.dev>
References: <235801@nixpkgs.nixlore.dev> <235801.patch.6913733c577f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235801#discussion_r1219861346
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/hobbes/default.nix b/pkgs/development/tools/hobbes/default.nix
> @@ -1,14 +1,24 @@
> [...]
>    src = fetchFromGitHub {
> -    owner = "morgan-stanley";
> +    owner = "morganstanley";
>      repo = "hobbes";
> -    rev = "737c7ca63516f6b3dca0e659c3de75d4325472d6";
> -    sha256 = "0fjsmz1sbrp6464mrb9ha7p615w2l2pdldsc2ayvcrvxfyi1r4gj";
> +    rev = "88a712b85bc896a4c87e60c12321445f1cdcfd00";
> +    sha256 = "sha256-2v0yk35/cLKTjX0Qbc8cjc7Y6bamRSa9GpPvGoxL2Cw=";

```suggestion
    hash = "sha256-2v0yk35/cLKTjX0Qbc8cjc7Y6bamRSa9GpPvGoxL2Cw=";
```
