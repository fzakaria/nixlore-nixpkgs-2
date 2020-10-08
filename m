From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] envchain: init at 1.0.1
Date: Thu, 08 Oct 2020 06:56:12 +0000
Message-ID: <99978.rc501487949@nixpkgs.nixlore.dev>
In-Reply-To: <99978.patch.dc83d21140cb@nixpkgs.nixlore.dev>
References: <99978@nixpkgs.nixlore.dev> <99978.patch.dc83d21140cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99978#discussion_r501487949
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/envchain/default.nix b/pkgs/tools/misc/envchain/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "sorah";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "0qxwiqhb8cg0zbn5p0mvnbyxx1xwvgiricrkjlvxz13sf2ngq87p";
> +  };
> +
> +  buildInputs = [ libsecret pkg-config readline ];

```suggestion
  nativeBuildInputs = [ pkg-config ];
 
  buildInputs = [ libsecret readline ];
```
