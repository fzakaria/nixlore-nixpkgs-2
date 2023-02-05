From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flare-signal: init at 0.5.3
Date: Sun, 05 Feb 2023 19:32:36 +0000
Message-ID: <198435.rc1096794660@nixpkgs.nixlore.dev>
In-Reply-To: <198435.patch.7c62bfae2aa6@nixpkgs.nixlore.dev>
References: <198435@nixpkgs.nixlore.dev> <198435.patch.7c62bfae2aa6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198435#discussion_r1096794660
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/flare-signal/default.nix b/pkgs/applications/networking/instant-messengers/flare-signal/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    rev = "${version}";
> +    sha256 = "sha256-gco8cqlO5t5ugbIaPWBbDpbp0E9j6rvTDRp4NQkUIl0=";
> +  };
> +
> +  cargoDeps = rustPlatform.fetchCargoTarball {
> +    inherit src;
> +    name = "${pname}-${version}";
> +    sha256 = "sha256-y1CHCSGHJlqMwogqWmpYAVkgUP2xGDS4xs99I1X81s4=";

```suggestion
    hash = "sha256-y1CHCSGHJlqMwogqWmpYAVkgUP2xGDS4xs99I1X81s4=";
```
