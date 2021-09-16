From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] align: init at 1.1.3
Date: Thu, 16 Sep 2021 18:09:57 +0000
Message-ID: <137893.rc710359726@nixpkgs.nixlore.dev>
In-Reply-To: <137893.patch.7b6eb919617d@nixpkgs.nixlore.dev>
References: <137893@nixpkgs.nixlore.dev> <137893.patch.7b6eb919617d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137893#discussion_r710359726
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/align/default.nix b/pkgs/tools/text/align/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +let
> +  pname = "align";
> +  version = "1.1.3";
> +  rev = "v${version}";
> +  owner = "Guitarbum722";
> +in buildGoPackage rec {
> +  inherit pname version rev;

```suggestion
buildGoModule rec {
  pname = "align";
  version = "1.1.3";
```
