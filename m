From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vector: Update meta to latest
Date: Sun, 02 Apr 2023 02:43:05 +0000
Message-ID: <224300.rc1155229229@nixpkgs.nixlore.dev>
In-Reply-To: <224300.patch.da9900671734@nixpkgs.nixlore.dev>
References: <224300@nixpkgs.nixlore.dev> <224300.patch.da9900671734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224300#discussion_r1155229229
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/vector/default.nix b/pkgs/tools/misc/vector/default.nix
> @@ -118,9 +118,9 @@ rustPlatform.buildRustPackage {
>    };
>  
>    meta = with lib; {
> -    description = "A high-performance logs, metrics, and events router";
> -    homepage = "https://github.com/timberio/vector";
> -    license = with licenses; [ asl20 ];
> +    description = "A high-performance observability data pipeline.";

Nit: We commonly remove the trailing period as suggested in [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#submitting-changes).

```suggestion
    description = "A high-performance observability data pipeline";
```
