From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] align: init at 1.1.3
Date: Thu, 16 Sep 2021 18:11:10 +0000
Message-ID: <137893.rc710360629@nixpkgs.nixlore.dev>
In-Reply-To: <137893.patch.7b6eb919617d@nixpkgs.nixlore.dev>
References: <137893@nixpkgs.nixlore.dev> <137893.patch.7b6eb919617d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137893#discussion_r710360629
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/align/default.nix b/pkgs/tools/text/align/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +in buildGoPackage rec {
> +  inherit pname version rev;
> +
> +  goPackagePath = "github.com/${owner}/${pname}";
> +
> +  src = fetchFromGitHub {
> +    inherit owner rev;
> +    repo = pname;

```suggestion
    owner = "Guitarbum722";
    repo = pname;
    rev = "v${version}";
```
