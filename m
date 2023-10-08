From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] confluent-cli: update 3.17.0 -> 3.37.0, add aarch64 darwin and linux
Date: Sun, 08 Oct 2023 04:02:58 +0000
Message-ID: <259683.rc1349618651@nixpkgs.nixlore.dev>
In-Reply-To: <259683.patch.bf89fe6ab26a@nixpkgs.nixlore.dev>
References: <259683@nixpkgs.nixlore.dev> <259683.patch.bf89fe6ab26a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259683#discussion_r1349618651
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/confluent-cli/default.nix b/pkgs/development/tools/confluent-cli/default.nix
> @@ -2,17 +2,29 @@
> [...]
> +      sha256 = "963ee2ee84335f501f8587eb5c388e8f3d7f115e32dff088e0cc8f2b334672cb";
> +
> +    # defaults to linux amd64
>      } else {
>        url = "https://s3-us-west-2.amazonaws.com/confluent.cloud/confluent-cli/archives/${version}/confluent_${version}_linux_amd64.tar.gz";
> -      sha256 = "3243beca4fefd49cf067f9a4df4f5072a8ac5dac91638e9f10ef0b0544d30445";
> -    });
> +      sha256 = "bc907fd2875503ce9f66d461fc283928f0fcabc0901443654738e9238d5439cf";

```suggestion
      hash = "bc907fd2875503ce9f66d461fc283928f0fcabc0901443654738e9238d5439cf";
```
