From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cdist: init at 7.0.0
Date: Wed, 04 Jan 2023 20:42:54 +0000
Message-ID: <209076.rc1061866908@nixpkgs.nixlore.dev>
In-Reply-To: <209076.patch.8d6777a94e2d@nixpkgs.nixlore.dev>
References: <209076@nixpkgs.nixlore.dev> <209076.patch.8d6777a94e2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209076#discussion_r1061866908
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/cdist/default.nix b/pkgs/tools/admin/cdist/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  version = "7.0.0";
> +  outputs = [ "out" "man" "doc" ];
> +
> +  src = fetchFromGitea {
> +    domain = "code.ungleich.ch";
> +    owner = "ungleich-public";
> +    repo = "cdist";
> +    rev = "be6e7fcc08d5c4e98f7ce30b157ee087010cd126";

At first glance it wooks like that the source is tagged.

```suggestion
    rev = "${version}";
```
