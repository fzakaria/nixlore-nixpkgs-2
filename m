From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hg-git: init at 0.10.2
Date: Mon, 25 Oct 2021 12:06:31 +0000
Message-ID: <142789.rc735532957@nixpkgs.nixlore.dev>
In-Reply-To: <142789@nixpkgs.nixlore.dev>
References: <142789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142789#discussion_r735532957
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hg-git/0.8.12.nix b/pkgs/development/python-modules/hg-git/0.8.12.nix
> @@ -0,0 +1,36 @@
> [...]
> +    sha256 = "13hbm0ki6s88r6p65ibvrbxnskinzdz0m9gsshb8s571p91ymfjn";
> +  };
> +
> +  propagatedBuildInputs = [ dulwich ];
> +
> +  # Needs patch to work with Mercurial 4.8
> +  # https://bitbucket.org/durin42/hg-git/issues/264/unexpected-keyword-argument-createopts-hg
> +  patches =

```suggestion
  patches = [
```
