From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hastygram: new python3 package and NixOS module
Date: Fri, 22 Jan 2021 18:44:06 +0000
Message-ID: <110523.rc562835161@nixpkgs.nixlore.dev>
In-Reply-To: <110523.patch.2578d5be05f6@nixpkgs.nixlore.dev>
References: <110523@nixpkgs.nixlore.dev> <110523.patch.2578d5be05f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110523#discussion_r562835161
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hastygram/default.nix b/pkgs/development/python-modules/hastygram/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +  postInstall = ''
> +    cp -r "${frontend}" "$out/frontend"
> +  '';
> +
> +  # Upstream has no unit-tests.
> +  doCheck = false;
> +
> +  meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```

deprecated by recent contributing guide change
