From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fishPlugins: add sdkman-for-fish
Date: Mon, 01 May 2023 21:56:19 +0000
Message-ID: <227125.rc1181923171@nixpkgs.nixlore.dev>
In-Reply-To: <227125.patch.c49009648108@nixpkgs.nixlore.dev>
References: <227125@nixpkgs.nixlore.dev> <227125.patch.c49009648108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227125#discussion_r1181923171
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/plugins/sdkman-for-fish.nix b/pkgs/shells/fish/plugins/sdkman-for-fish.nix
> @@ -0,0 +1,20 @@
> [...]
> +    owner = "reitzig";
> +    repo = "sdkman-for-fish";
> +    rev = "v${version}";
> +    hash = "sha256-bfWQ2al0Xy8bnJt5euziHz/+qhyri4qWy47VDoPwQcg=";
> +  };
> +
> +  meta = with lib; {
> +    description = " Adds support for SDKMAN! to fish";

```suggestion
    description = "Adds support for SDKMAN! to fish";
```
