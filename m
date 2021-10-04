From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] typos: init at 1.1.9
Date: Mon, 04 Oct 2021 09:26:12 +0000
Message-ID: <140458.rc721190775@nixpkgs.nixlore.dev>
In-Reply-To: <140458.patch.476b094f2998@nixpkgs.nixlore.dev>
References: <140458@nixpkgs.nixlore.dev> <140458.patch.476b094f2998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140458#discussion_r721190775
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/typos/default.nix b/pkgs/development/tools/typos/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "crate-ci";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256:10ydsp77v4kf1qsq5wyc02iyfsdy0rpcyxycp2lqz9qy3g3ih7vm";
> +  };
> +
> +  cargoSha256 = "sha256:1i6999nmg4pahpp4fz4qm4rx8iixa13zjwlhyixwjwbag1w8l3gp";

```suggestion
    sha256 = "10ydsp77v4kf1qsq5wyc02iyfsdy0rpcyxycp2lqz9qy3g3ih7vm";
  };

  cargoSha256 = "1i6999nmg4pahpp4fz4qm4rx8iixa13zjwlhyixwjwbag1w8l3gp";
```
