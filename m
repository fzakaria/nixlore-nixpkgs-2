From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsbsms: init at 2.0.2 and 2.3.0
Date: Tue, 09 Nov 2021 04:13:13 +0000
Message-ID: <145154.rc745275452@nixpkgs.nixlore.dev>
In-Reply-To: <145154.patch.d73c2f3a0e77@nixpkgs.nixlore.dev>
References: <145154@nixpkgs.nixlore.dev> <145154.patch.d73c2f3a0e77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145154#discussion_r745275452
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libsbsms/common.nix b/pkgs/development/libraries/libsbsms/common.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  src = fetchurl {
> +    inherit url sha256;
> +  };
> +
> +  nativeBuildInputs = [
> +    gcc
> +  ];

should be available from `stdenv`
```suggestion
```
