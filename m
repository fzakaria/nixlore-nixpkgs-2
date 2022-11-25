From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] honk: init at 0.9.8
Date: Fri, 25 Nov 2022 15:51:58 +0000
Message-ID: <202698.rc1032567837@nixpkgs.nixlore.dev>
In-Reply-To: <202698.patch.f5339d2339eb@nixpkgs.nixlore.dev>
References: <202698@nixpkgs.nixlore.dev> <202698.patch.f5339d2339eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202698#discussion_r1032567837
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/honk/default.nix b/pkgs/servers/honk/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    url = "https://humungus.tedunangst.com/r/honk/d/honk-${version}.tgz";
> +    sha256 = "0vh8y1aj2w0y2zxmybhik4iv7myyldfzkd75nzgmlz3vycr60rh6";
> +  };
> +
> +  buildInputs = [ sqlite ];
> +  postPatch = ''
> +    rm -rf toys/
> +  '';

```suggestion
  subPackages = [ "." ];
```
