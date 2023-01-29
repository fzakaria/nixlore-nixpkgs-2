From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] findex: init at 0.7.1
Date: Sun, 29 Jan 2023 14:51:37 +0000
Message-ID: <211336.rc1089982457@nixpkgs.nixlore.dev>
In-Reply-To: <211336.patch.eec584d627fe@nixpkgs.nixlore.dev>
References: <211336@nixpkgs.nixlore.dev> <211336.patch.eec584d627fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211336#discussion_r1089982457
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/findex/default.nix b/pkgs/applications/misc/findex/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "findex";
> +  version = "v0.7.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "mdgaziur";
> +    repo = pname;
> +    rev = version;

```suggestion
  version = "0.7.1";

  src = fetchFromGitHub {
    owner = "mdgaziur";
    repo = pname;
    rev = "v${version}";
```
