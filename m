From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.scikit-misc: init at 0.1.4
Date: Mon, 18 Oct 2021 15:31:11 +0000
Message-ID: <137464.rc731056208@nixpkgs.nixlore.dev>
In-Reply-To: <137464.patch.60553d262c5a@nixpkgs.nixlore.dev>
References: <137464@nixpkgs.nixlore.dev> <137464.patch.60553d262c5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137464#discussion_r731056208
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scikit-misc/default.nix b/pkgs/development/python-modules/scikit-misc/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "has2k1";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "1h8lxyazvq3b2c8blj131zn8wkbzjb8ynpr2a7yaanblfsbzdv92";
> +  };
> +
> +  patchPhase = ''

```suggestion
  postPatch = ''
```
