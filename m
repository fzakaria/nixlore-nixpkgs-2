From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ember-cli: init at 5.3.0
Date: Sun, 15 Oct 2023 01:15:49 +0000
Message-ID: <260990.rc1359695441@nixpkgs.nixlore.dev>
In-Reply-To: <260990.patch.6da9ffc641b7@nixpkgs.nixlore.dev>
References: <260990@nixpkgs.nixlore.dev> <260990.patch.6da9ffc641b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260990#discussion_r1359695441
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/em/ember-cli/package.nix b/pkgs/by-name/em/ember-cli/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  version = "5.3.0";
> +in
> +mkYarnPackage rec {
> +  inherit pname version;
> +
> +  src = fetchFromGitHub {
> +    owner = "ember-cli";
> +    repo = pname;

```suggestion
    repo = "ember-cli";
```
They are semantically different, this practice should be removed from nixpkgs.
