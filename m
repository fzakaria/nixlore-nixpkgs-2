From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opentelemetry-collector: init at 0.26.0
Date: Sun, 16 May 2021 23:09:08 +0000
Message-ID: <123232.rc633152005@nixpkgs.nixlore.dev>
In-Reply-To: <123232.patch.7bb30a2bc4e6@nixpkgs.nixlore.dev>
References: <123232@nixpkgs.nixlore.dev> <123232.patch.7bb30a2bc4e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123232#discussion_r633152005
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/opentelemetry-collector/default.nix b/pkgs/tools/misc/opentelemetry-collector/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +buildGoModule rec {
> +  pname = "opentelemetry-collector";
> +  version = "0.26.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "open-telemetry";
> +    repo = "${pname}-contrib";

```suggestion
    repo = "opentelemetry-collector-contrib";
```
