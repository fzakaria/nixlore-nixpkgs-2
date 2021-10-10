From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mycorrhiza: init at 1.5.0
Date: Sun, 10 Oct 2021 16:26:08 +0000
Message-ID: <141174.rc725663837@nixpkgs.nixlore.dev>
In-Reply-To: <141174.patch.bc4121418d5a@nixpkgs.nixlore.dev>
References: <141174@nixpkgs.nixlore.dev> <141174.patch.bc4121418d5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141174#discussion_r725663837
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mycorrhiza/default.nix b/pkgs/servers/mycorrhiza/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  version = "1.5.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "bouncepaw";
> +    repo = "mycorrhiza";
> +    rev = "v${version}";
> +    sha256 = "0manay7gfybzk28dp9a8xdfpbhxm1dbnvcyp4mjhh449n8jlp4bq";
> +    fetchSubmodules = true;

```suggestion
```

there are no submodules in this repo.
