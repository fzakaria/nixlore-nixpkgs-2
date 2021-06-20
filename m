From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hash-identifier: init at 1.2
Date: Sun, 20 Jun 2021 22:51:15 +0000
Message-ID: <127490.rc654999629@nixpkgs.nixlore.dev>
In-Reply-To: <127490.patch.36f6ee3debea@nixpkgs.nixlore.dev>
References: <127490@nixpkgs.nixlore.dev> <127490.patch.36f6ee3debea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127490#discussion_r654999629
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/hash-identifier/default.nix b/pkgs/tools/security/hash-identifier/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "hash-identifier";
> +  version = "1.2";
> +
> +  src = fetchFromGitLab {
> +    owner = "kalilinux";
> +    repo = "packages/hash-identifier";
> +    rev = "20ebdd2f33ffc1bdcc010ff582be203696b0bb2e";

```suggestion
    rev = "kali/1.2+git20180314-0kali1";
```
