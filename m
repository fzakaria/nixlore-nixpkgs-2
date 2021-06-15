From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] whitesur-icon-theme: init at 2021-05-20
Date: Tue, 15 Jun 2021 01:02:20 +0000
Message-ID: <126783.rc651373479@nixpkgs.nixlore.dev>
In-Reply-To: <126783.patch.9a0b2e118189@nixpkgs.nixlore.dev>
References: <126783@nixpkgs.nixlore.dev> <126783.patch.9a0b2e118189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126783#discussion_r651373479
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/whitesur-icon-theme/default.nix b/pkgs/data/icons/whitesur-icon-theme/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    repo = pname;
> +    rev = version;
> +    sha256 = "KboUYozTleOBKNun66g2oj7u/36hyQsPtRSk/x/LAWo=";
> +  };
> +
> +  nativeBuildInputs = [ gtk3 ];
> +
> +  BuildInputs = [

```suggestion
  buildInputs = [
```
