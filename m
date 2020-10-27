From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jsonnet-bundler: init at 0.4.0
Date: Tue, 27 Oct 2020 19:40:34 +0000
Message-ID: <101865.rc512978909@nixpkgs.nixlore.dev>
In-Reply-To: <101865.patch.09edea6af900@nixpkgs.nixlore.dev>
References: <101865@nixpkgs.nixlore.dev> <101865.patch.09edea6af900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101865#discussion_r512978909
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/jsonnet-bundler/default.nix b/pkgs/development/tools/jsonnet-bundler/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  doCheck = true;
> +
> +  subPackages = [ "cmd/jb" ];
> +
> +  buildFlagsArray = [ "-ldflags=-s -w -X main.Version=${version}" ];
> +
> +  meta = with lib; {
> +    description = "A jsonnet package manager.";

```suggestion
    description = "A jsonnet package manager";
```
`meta.description` should not have a period at the end, see [contributing guide](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
