From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Physlock switch branch
Date: Sat, 04 Nov 2023 14:55:30 +0000
Message-ID: <170948.rc1382411099@nixpkgs.nixlore.dev>
In-Reply-To: <170948.patch.8aa4974f37a3@nixpkgs.nixlore.dev>
References: <170948@nixpkgs.nixlore.dev> <170948.patch.8aa4974f37a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170948#discussion_r1382411099
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/screensavers/physlock/default.nix b/pkgs/misc/screensavers/physlock/default.nix
> @@ -1,17 +1,21 @@
> [...]
>    src = fetchFromGitHub {
> -    owner = "muennich";
> +    owner = "menglishca";
>      repo = pname;
> -    rev = "v${version}";
> -    sha256 = "1mz4xxjip5ldiw9jgfq9zvqb6w10bcjfx6939w1appqg8f521a7s";
> +    rev = "9618016bee86c7af6121f96b4a54e85d8a49d3d1";
> +    sha256 = "sha256-VzwT2aAflmjTWJMxJYQAH/jas/WOljgvrBDXP/bZ7ZU=";

```suggestion
    hash = "sha256-VzwT2aAflmjTWJMxJYQAH/jas/WOljgvrBDXP/bZ7ZU=";
```
