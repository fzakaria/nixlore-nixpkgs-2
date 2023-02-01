From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ttfb: init at 1.6.0
Date: Wed, 01 Feb 2023 02:41:36 +0000
Message-ID: <212636.rc1092704817@nixpkgs.nixlore.dev>
In-Reply-To: <212636.patch.89bd9fcc57e5@nixpkgs.nixlore.dev>
References: <212636@nixpkgs.nixlore.dev> <212636.patch.89bd9fcc57e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212636#discussion_r1092704817
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ttfb/default.nix b/pkgs/development/tools/ttfb/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  meta = with lib; {
> +    description = "CLI-Tool to measure the TTFB (time to first byte) of HTTP(S) requests.";
> +    longDescription = ''
> +      This crate measures the times of DNS lookup, TCP connect, TLS handshake, and HTTP's TTFB
> +      for a given IP or domain.
> +    '';
> +    homepage = "https://github.com/phip1611/ttfb";
> +    changelog = "https://github.com/phip1611/ttfb/blob/main/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/phip1611/ttfb/blob/v${version}/CHANGELOG.md";
```
