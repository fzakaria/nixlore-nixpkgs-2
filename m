From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] headache: 1.06 -> 1.07
Date: Wed, 04 Oct 2023 07:11:59 +0000
Message-ID: <242104.rc1345304192@nixpkgs.nixlore.dev>
In-Reply-To: <242104.patch.b992fc146317@nixpkgs.nixlore.dev>
References: <242104@nixpkgs.nixlore.dev> <242104.patch.b992fc146317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242104#discussion_r1345304192
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/headache/default.nix b/pkgs/development/tools/headache/default.nix
> @@ -1,22 +1,24 @@
> [...]
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "sha256-BA7u09MKYMyspFX8AcAkDVA6UUG5DKAdbIDdt+b3Fc4=";
> +    sha256 = "sha256-RL80ggcJSJFu2UTECUNP6KufRhR8ZnG7sQeYzhrw37g=";
>    };
>  
>    propagatedBuildInputs = [
>      (camomile.override { version = "1.0.2"; })

```suggestion
    camomile
```
Headache has been updated to camomile 2.0 according to release notes, and it doesn't build with current setup
