From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snowflake: init at 1.1.0
Date: Thu, 21 Oct 2021 21:50:25 +0000
Message-ID: <142367.rc734070006@nixpkgs.nixlore.dev>
In-Reply-To: <142367.patch.cc73b42c4fcf@nixpkgs.nixlore.dev>
References: <142367@nixpkgs.nixlore.dev> <142367.patch.cc73b42c4fcf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142367#discussion_r734070006
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/snowflake/default.nix b/pkgs/tools/networking/snowflake/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  vendorSha256 = "15nzqibrymbbn6cwz3267jxk60xr5f6v3akwplhjzcc16bgrcx57";
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "A pluggable transport proxy";
> +    homepage = "https://snowflake.torproject.org";
> +    repositories.git = "https://git.torproject.org/pluggable-transports/snowflake.git";

```suggestion
```
