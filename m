From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yandex-browser: 23.7.1.1215-1 -> 23.9.1.962-1
Date: Sat, 28 Oct 2023 16:25:53 +0000
Message-ID: <249159.rc1375278982@nixpkgs.nixlore.dev>
In-Reply-To: <249159.patch.82d14369fd77@nixpkgs.nixlore.dev>
References: <249159@nixpkgs.nixlore.dev> <249159.patch.82d14369fd77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249159#discussion_r1375278982
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/yandex-browser/default.nix b/pkgs/applications/networking/browsers/yandex-browser/default.nix
> @@ -47,15 +47,38 @@
> [...]
> +let
> +  version = {
> +    corporate = "23.7.4.985-1";
> +    beta = "23.9.1.1028-1";
> +    stable = "23.9.1.962-1";
> +  }.${edition};
> +
> +  sha256 = {

```suggestion
  hash = {
```
