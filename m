From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] honeycomb-refinery: init at 1.19.0
Date: Thu, 10 Nov 2022 23:43:20 +0000
Message-ID: <200424.rc1019707887@nixpkgs.nixlore.dev>
In-Reply-To: <200424.patch.bb6bd4411000@nixpkgs.nixlore.dev>
References: <200424@nixpkgs.nixlore.dev> <200424.patch.bb6bd4411000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200424#discussion_r1019707887
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/tracing/honeycomb/refinery/default.nix b/pkgs/servers/tracing/honeycomb/refinery/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  pname = "honeycomb-refinery";
> +  version = "1.18.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "honeycombio";
> +    repo = "refinery";
> +    rev = "v${version}";
> +    sha256 = "sha256-aWam16muUFA7Z0gTArYuNsxanlOaRlYJma7LN0u1XlE=";

```suggestion
    hash = "sha256-aWam16muUFA7Z0gTArYuNsxanlOaRlYJma7LN0u1XlE=";
```
