From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update ExprTk to tag 0.0.2
Date: Thu, 23 Feb 2023 21:44:04 +0000
Message-ID: <217617.rc1116276987@nixpkgs.nixlore.dev>
In-Reply-To: <217617.patch.a3b986124252@nixpkgs.nixlore.dev>
References: <217617@nixpkgs.nixlore.dev> <217617.patch.a3b986124252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217617#discussion_r1116276987
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/exprtk/default.nix b/pkgs/development/libraries/exprtk/default.nix
> @@ -2,13 +2,13 @@
> [...]
>    src = fetchFromGitHub {
>      owner = "ArashPartow";
> -    repo = "exprtk";
> -    rev = "806c519c91fd08ba4fa19380dbf3f6e42de9e2d1";
> -    hash = "sha256-5/k+y3gNJeggfwXmtAVqmaiV+BXX+WKtWwZWcQSrQDM=";
> +    repo  = "exprtk";
> +    rev   = "f46bffcd6966d38a09023fb37ba9335214c9b959";
> +    hash  = "sha256-ZV5nS6wEbKfzXhfXEtVlkwaEtxpTOYQaGlaxKx3FIvE=";

```suggestion
    repo = pname;
    rev = version;
    hash = "sha256-ZV5nS6wEbKfzXhfXEtVlkwaEtxpTOYQaGlaxKx3FIvE=";
```
