From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fishPlugins: add sdkman-for-fish
Date: Thu, 20 Apr 2023 15:29:23 +0000
Message-ID: <227125.rc1172764115@nixpkgs.nixlore.dev>
In-Reply-To: <227125.patch.c49009648108@nixpkgs.nixlore.dev>
References: <227125@nixpkgs.nixlore.dev> <227125.patch.c49009648108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227125#discussion_r1172764115
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/plugins/sdkman-for-fish.nix b/pkgs/shells/fish/plugins/sdkman-for-fish.nix
> @@ -0,0 +1,20 @@
> [...]
> +  pname = "sdkman";
> +  version = "1.4.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "reitzig";
> +    repo = "sdkman-for-fish";
> +    rev = "v${version}";
> +    sha256 = "sha256-bfWQ2al0Xy8bnJt5euziHz/+qhyri4qWy47VDoPwQcg=";

```suggestion
    hash = "sha256-bfWQ2al0Xy8bnJt5euziHz/+qhyri4qWy47VDoPwQcg=";
```
SRI hash is preferable.
