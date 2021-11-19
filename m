From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snowflake: init at 1.1.0
Date: Fri, 19 Nov 2021 12:22:39 +0000
Message-ID: <142367.rc753147837@nixpkgs.nixlore.dev>
In-Reply-To: <142367.patch.cc73b42c4fcf@nixpkgs.nixlore.dev>
References: <142367@nixpkgs.nixlore.dev> <142367.patch.cc73b42c4fcf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142367#discussion_r753147837
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/snowflake/default.nix b/pkgs/tools/networking/snowflake/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  vendorSha256 = "15nzqibrymbbn6cwz3267jxk60xr5f6v3akwplhjzcc16bgrcx57";
> +
> +  meta = with lib; {
> +    description = "A pluggable transport proxy";
> +    homepage = "https://snowflake.torproject.org";
> +    maintainers = with maintainers; [ witchof0x20 ];
> +    license = with lib.licenses; [

```suggestion
    license = with licenses; [
```
already done by the with.
