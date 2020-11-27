From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perfect-hash: init at 0.4.1
Date: Fri, 27 Nov 2020 23:22:33 +0000
Message-ID: <97823.rc531806086@nixpkgs.nixlore.dev>
In-Reply-To: <97823.patch.f825a02eb1dd@nixpkgs.nixlore.dev>
References: <97823@nixpkgs.nixlore.dev> <97823.patch.f825a02eb1dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97823#discussion_r531806086
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/perfect-hash/default.nix b/pkgs/development/tools/misc/perfect-hash/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  # understand how to use this program, so we use git source.
> +  src = fetchFromGitHub {
> +    owner = "ilanschnell";
> +    repo = "perfect-hash";
> +    rev = version;
> +    sha256 = "0gkc3n613hl0q4jknrh2nm1n96j97p36q9jjgarb9d8yii9q7792";
> +  };
> +  postInstall = ''

```suggestion
  };

  postInstall = ''
```
