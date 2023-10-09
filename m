From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] regols: init at 0.2.2
Date: Mon, 09 Oct 2023 19:17:35 +0000
Message-ID: <230297.rc1350716031@nixpkgs.nixlore.dev>
In-Reply-To: <230297.r1665136305@nixpkgs.nixlore.dev>
References: <230297@nixpkgs.nixlore.dev> <230297.r1665136305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230297#discussion_r1350716031
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/language-servers/regols/default.nix b/pkgs/development/tools/language-servers/regols/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "kitagry";
> +    repo = "regols";
> +    rev = "v${version}";
> +    sha256 = "sha256-2ZwmIlv3kJ26p15t7NvB9sX2GO+B3ypeNl50b7XA0Iw=";
> +  };
> +
> +  vendorSha256 = "sha256-N6gtkZSNLXz3B961grM3xHzm7x4/kzcLkDOgiFLGp8U=";

Nit:

```suggestion
  vendorHash = "sha256-N6gtkZSNLXz3B961grM3xHzm7x4/kzcLkDOgiFLGp8U=";
```
