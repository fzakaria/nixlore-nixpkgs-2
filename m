From: "3JlOy-PYCCKUi" <3JlOy-PYCCKUi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protonup-rs: init 0.6.0
Date: Tue, 24 Oct 2023 19:17:57 +0000
Message-ID: <259262.rc1370709794@nixpkgs.nixlore.dev>
In-Reply-To: <259262.r1695712259@nixpkgs.nixlore.dev>
References: <259262@nixpkgs.nixlore.dev> <259262.r1695712259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259262#discussion_r1370709794
X-GitHub-Login: 3JlOy-PYCCKUi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/protonup-rs/default.nix b/pkgs/applications/misc/protonup-rs/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  pname = "protonup-rs";
> +  version = "0.6.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "auyer";
> +    repo = "Protonup-rs";
> +    rev = "main";
> +    sha256 = "sha256-IDxFK0+p5OFycKJHpw+QNCEIIF0bRRLO7tZzwiQ4IaA=";

You should use `hash` instead of `sha256`.

```suggestion
    hash = "sha256-IDxFK0+p5OFycKJHpw+QNCEIIF0bRRLO7tZzwiQ4IaA=";
```
