From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fclones: init at 0.14.0
Date: Mon, 06 Sep 2021 13:05:13 +0000
Message-ID: <136806.rc702886809@nixpkgs.nixlore.dev>
In-Reply-To: <136806.patch.e5880bd760b3@nixpkgs.nixlore.dev>
References: <136806@nixpkgs.nixlore.dev> <136806.patch.e5880bd760b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136806#discussion_r702886809
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fclones/default.nix b/pkgs/tools/misc/fclones/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  pname = "fclones";
> +  version = "0.14.0";
> +
> +  src = fetchgit {
> +    url = "https://github.com/pkolaczk/${pname}";
> +    rev = "v${version}";
> +    sha256 = "1ni5amy903cy822yhw070bcrrixrw2m1vr66q1h32bc98pyv4w05";
> +  };

```suggestion
  src = fetchFromGitHub {
    owner = "pkolaczk";
    repo = pname;
    rev = "v${version}";
    sha256 = "1ni5amy903cy822yhw070bcrrixrw2m1vr66q1h32bc98pyv4w05";
  };
```
