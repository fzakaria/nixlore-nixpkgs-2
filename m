From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oneshot: init at 1.0.1
Date: Sat, 11 Jul 2020 09:11:56 +0000
Message-ID: <92792.rc453175262@nixpkgs.nixlore.dev>
In-Reply-To: <92792.patch.68a15c260a1d@nixpkgs.nixlore.dev>
References: <92792@nixpkgs.nixlore.dev> <92792.patch.68a15c260a1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92792#discussion_r453175262
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/oneshot/default.nix b/pkgs/tools/networking/oneshot/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +buildGoModule rec {
> +  pname = "oneshot";
> +  version = "1.0.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "raphaelreyna";
> +    repo = "oneshot";

Optional ;):

```suggestion
    repo = pname;
```
