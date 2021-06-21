From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hash-identifier: init at 1.2
Date: Mon, 21 Jun 2021 09:02:43 +0000
Message-ID: <127490.rc655201080@nixpkgs.nixlore.dev>
In-Reply-To: <127490.patch.36f6ee3debea@nixpkgs.nixlore.dev>
References: <127490@nixpkgs.nixlore.dev> <127490.patch.36f6ee3debea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127490#discussion_r655201080
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/hash-identifier/default.nix b/pkgs/tools/security/hash-identifier/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  pname = "hash-identifier";
> +  version = "1.2";
> +
> +  src = fetchFromGitLab {
> +    owner = "kalilinux";
> +    repo = "packages/hash-identifier";
> +    rev = "kali/${version}+git20180314-0kali1";
> +    sha256 = "2cGF7lRXG+w7QsztbEWanvifPtjOwPNMvm660z4rxZA=";

```suggestion
    sha256 = "1amz48ijwjjkccg6gmdn3ffnyp2p52ksagy4m9gy8l2v5wj3j32h";
```

https://logs.nix.ci/?key=nixos/nixpkgs.127490&attempt_id=c9e68dce-d822-4386-9b6a-31ddd066fb7f
