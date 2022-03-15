From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dtail: init at 4.0.0
Date: Tue, 15 Mar 2022 10:26:24 +0000
Message-ID: <164152.rc826807849@nixpkgs.nixlore.dev>
In-Reply-To: <164152.patch.298b9ae24da7@nixpkgs.nixlore.dev>
References: <164152@nixpkgs.nixlore.dev> <164152.patch.298b9ae24da7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164152#discussion_r826807849
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/dtail/default.nix b/pkgs/tools/system/dtail/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-dn8bcCgz3Bj7jsTS4O+RhhTh4qHXE3auRwgnomtrhvU=";
> +  };
> +
> +  doCheck = false;
> +
> +  buildInputs = lib.optionals aclSupport [ acl ];

```suggestion
  buildInputs = lib.optional aclSupport acl;
```
