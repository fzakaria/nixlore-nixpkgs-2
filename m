From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] octosql: init at 0.9.3
Date: Fri, 09 Sep 2022 14:13:53 +0000
Message-ID: <190467.rc967120408@nixpkgs.nixlore.dev>
In-Reply-To: <190467.patch.d4fd52acde1e@nixpkgs.nixlore.dev>
References: <190467@nixpkgs.nixlore.dev> <190467.patch.d4fd52acde1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190467#discussion_r967120408
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/octosql/default.nix b/pkgs/tools/misc/octosql/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +buildGo118Module rec {
> +  pname = "octosql";
> +  version = "0.9.3";
> +
> +  src = fetchFromGitHub {
> +    owner  = "cube2222";
> +    repo   = pname;
> +    rev    = "v" + version;

```suggestion
    rev    = "v${version}";
```
