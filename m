From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mycorrhiza: init at 1.5.0
Date: Sun, 10 Oct 2021 16:25:08 +0000
Message-ID: <141174.rc725663739@nixpkgs.nixlore.dev>
In-Reply-To: <141174.patch.bc4121418d5a@nixpkgs.nixlore.dev>
References: <141174@nixpkgs.nixlore.dev> <141174.patch.bc4121418d5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141174#discussion_r725663739
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mycorrhiza/default.nix b/pkgs/servers/mycorrhiza/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  };
> +
> +  vendorSha256 = "1br1p8cnyv2xpwnld3ydd87zxbdwl962f6yww8i8xbsm7881bl0d";
> +
> +  subPackages = [ "." ];
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +  propagatedBuildInputs = [ git ];

```suggestion
```
not required, makeWrapper takes care of that.
