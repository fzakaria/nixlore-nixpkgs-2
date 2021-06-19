From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jrsonnet: init at 0.3.8
Date: Sat, 19 Jun 2021 06:18:12 +0000
Message-ID: <127401.rc654755702@nixpkgs.nixlore.dev>
In-Reply-To: <127401.patch.be9ef6c5480a@nixpkgs.nixlore.dev>
References: <127401@nixpkgs.nixlore.dev> <127401.patch.be9ef6c5480a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127401#discussion_r654755702
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/jrsonnet/default.nix b/pkgs/development/compilers/jrsonnet/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  cargoSha256 = "sha256-KGQ3n3BBgLCT3ITIM8p9AxNa62ek4GHymqoD0eQSVKQ=";
> +
> +  meta = {
> +    description = "Purely-functional configuration language that helps you define JSON data";
> +    maintainers = with lib.maintainers; [ lach ];
> +    license = lib.licenses.mit;
> +    homepage = "https://github.com/CertainLach/jrsonnet";
> +    platforms = lib.platforms.all;

```suggestion
```
set by rust
