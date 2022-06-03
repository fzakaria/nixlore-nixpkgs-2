From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] healthchecks: init at 2.2.1
Date: Fri, 03 Jun 2022 10:57:21 +0000
Message-ID: <175919.rc888840769@nixpkgs.nixlore.dev>
In-Reply-To: <175919.patch.12d45dc3131d@nixpkgs.nixlore.dev>
References: <175919@nixpkgs.nixlore.dev> <175919.patch.12d45dc3131d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175919#discussion_r888840769
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/healthchecks/default.nix b/pkgs/servers/web-apps/healthchecks/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +      repo = pname;
> +      rev = "v${version}";
> +      sha256 = "sha256-cO10jILCcMaLb5YGra09x6e9jP6k0wrLm5Vx9jCTRiA=";
> +    };
> +
> +    format = "other";
> +    patches = [];
> +    propagatedBuildInputs = with py.pkgs; [

```suggestion

    propagatedBuildInputs = with py.pkgs; [
```
