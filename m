From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gh-eco: init 0.1.0
Date: Wed, 01 Jun 2022 11:36:33 +0000
Message-ID: <175699.rc886701248@nixpkgs.nixlore.dev>
In-Reply-To: <175699.patch.a1102f680051@nixpkgs.nixlore.dev>
References: <175699@nixpkgs.nixlore.dev> <175699.patch.a1102f680051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175699#discussion_r886701248
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/gh-eco/default.nix b/pkgs/tools/misc/gh-eco/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  # No tests
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/coloradocolby/gh-eco";
> +    description = "gh extension to explore the ecosystem";
> +    license = licenses.mit;
> +    platforms = go.meta.platforms or lib.platforms.all;

Default for `buildGoModule`

```suggestion
```
