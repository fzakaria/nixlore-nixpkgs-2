From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hblock: init at 3.4.1
Date: Mon, 08 May 2023 17:14:23 +0000
Message-ID: <230704.rc1187686326@nixpkgs.nixlore.dev>
In-Reply-To: <230704.patch.6fbca348755d@nixpkgs.nixlore.dev>
References: <230704@nixpkgs.nixlore.dev> <230704.patch.6fbca348755d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230704#discussion_r1187686326
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/hblock/default.nix b/pkgs/tools/networking/hblock/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    owner = "hectorm";
> +    repo = "hblock";
> +    rev = "v${version}";
> +    hash = "sha256-yOX/CsWs5HVH9s0KCzZm6PPqlDJHxz46jJB6KKC7Hsg=";
> +  };
> +
> +  dontConfigure = true;
> +

this is a noop when the project doesn't have a configure script

```suggestion
```
