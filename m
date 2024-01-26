From: "farcaller" <farcaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haraka: init at 3.0.2
Date: Fri, 26 Jan 2024 14:13:31 +0000
Message-ID: <251994.rc1467701759@nixpkgs.nixlore.dev>
In-Reply-To: <251994.rc1467682272@nixpkgs.nixlore.dev>
References: <251994@nixpkgs.nixlore.dev> <251994.rc1467682272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251994#discussion_r1467701759
X-GitHub-Login: farcaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/haraka/package.nix b/pkgs/by-name/ha/haraka/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-JCrgKpqX+qS1P7WNlxq90iXysW7gRERD+UVWgz1U9II=";
> +  };
> +
> +  npmDepsHash = "sha256-9LMkMmOJJ0cmq1hsoYW+SMTptffujk8lcWNX9pSVJrY=";
> +
> +  postPatch = ''
> +    cp ${./package-lock.json} ./package-lock.json

Exactly. The upstream people are [firm believers](https://github.com/haraka/Haraka/blob/master/.gitignore#L15) of no locking. 🤷
