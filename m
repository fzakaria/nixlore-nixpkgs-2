From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beancount-ing-diba: init 0.5.0
Date: Sun, 26 Dec 2021 20:21:41 +0000
Message-ID: <151216.rc775281493@nixpkgs.nixlore.dev>
In-Reply-To: <151216.patch.641913bdb644@nixpkgs.nixlore.dev>
References: <151216@nixpkgs.nixlore.dev> <151216.patch.641913bdb644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151216#discussion_r775281493
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/beancount/beancount-ing-diba.nix b/pkgs/applications/office/beancount/beancount-ing-diba.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  format = "pyproject";
> +
> +  nativeBuildInputs = [
> +    poetry
> +  ];
> +
> +  meta = with lib;

Apologies, my previous suggestion wasn't quite right. This should make the derivation evaluate again:
```suggestion
  meta = with lib; {
```
