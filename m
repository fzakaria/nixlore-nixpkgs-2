From: "BenediktBroich" <BenediktBroich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cartridges: init at 2.0.4
Date: Thu, 06 Jul 2023 18:06:32 +0000
Message-ID: <234486.rc1254766452@nixpkgs.nixlore.dev>
In-Reply-To: <234486.patch.15259fffeb0c@nixpkgs.nixlore.dev>
References: <234486@nixpkgs.nixlore.dev> <234486.patch.15259fffeb0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234486#discussion_r1254766452
X-GitHub-Login: BenediktBroich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/cartridges/default.nix b/pkgs/applications/misc/cartridges/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  pname = "cartridges";
> +  version = "2.0.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "kra-mo";
> +    repo = "cartridges";
> +    rev = "v${finalAttrs.version}";
> +    sha256 = "sha256-ApPO8OhKVg4Wcp+oYHLcgLksi0muOpGlv/p0zsKxTM4=";

```suggestion
    sha256 = "sha256-vtfSDyJeqsyMBkDIqcXceYZi9ODcB/YinLg5qp606zk=";
```
