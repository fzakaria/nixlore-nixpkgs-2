From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] s3ql: 3.3.2 -> 3.6.0
Date: Thu, 22 Jul 2021 00:43:59 +0000
Message-ID: <106283.rc674433033@nixpkgs.nixlore.dev>
In-Reply-To: <106283.patch.e405f809ee6b@nixpkgs.nixlore.dev>
References: <106283@nixpkgs.nixlore.dev> <106283.patch.e405f809ee6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106283#discussion_r674433033
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/s3ql/default.nix b/pkgs/tools/backup/s3ql/default.nix
> @@ -1,31 +1,48 @@
> [...]
>      repo = pname;
>      rev = "release-${version}";
> -    sha256 = "1x0xj8clfs8fdczn8skc2wag5i4z47bsvlczn22iaf20hll1bb2w";
> +    sha256 = "04w8b15mwvyxnq146diblgs83mwsz9m0xmnsss5d1z2vz32i1q3z";
>    };
>  
> -  checkInputs = [ which ] ++ (with python3Packages; [ cython pytest ]);
> +  prePatch = ''

```suggestion
  postPatch = ''
```
