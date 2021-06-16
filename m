From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ytmdl: init at 2021.05.26
Date: Wed, 16 Jun 2021 16:41:14 +0000
Message-ID: <127000.rc652863802@nixpkgs.nixlore.dev>
In-Reply-To: <127000.patch.3e2dedb80525@nixpkgs.nixlore.dev>
References: <127000@nixpkgs.nixlore.dev> <127000.patch.3e2dedb80525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127000#discussion_r652863802
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ytmdl/default.nix b/pkgs/tools/misc/ytmdl/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "deepjyoti30";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "sha256-AYBhPmv1/cOaMh44kqm7JpJSudHbfriiJztcGL5mbEk=";
> +  };
> +
> +  prePatch = ''

```suggestion
  postPatch = ''
```
