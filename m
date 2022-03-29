From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.hepunits: init at 2.2.0
Date: Tue, 29 Mar 2022 23:50:33 +0000
Message-ID: <166299.rc837997509@nixpkgs.nixlore.dev>
In-Reply-To: <166299.patch.34f5c38b509b@nixpkgs.nixlore.dev>
References: <166299@nixpkgs.nixlore.dev> <166299.patch.34f5c38b509b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166299#discussion_r837997509
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/particle/default.nix b/pkgs/development/python-modules/particle/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-HoWWwoGMrkRqlYzrF2apGsxsZAHwHbHSO5TCSCelxUc=";
> +  };
> +  nativeBuildInputs = [
> +    # Otherwise version 0.0.0 is written to .dist-info directory and no error
> +    # is shown.

```suggestion
  };

  nativeBuildInputs = [
```
That is expected and does not need a comment.
