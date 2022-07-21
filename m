From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fbjni: init at 0.3.0
Date: Thu, 21 Jul 2022 22:33:36 +0000
Message-ID: <182286.rc927152149@nixpkgs.nixlore.dev>
In-Reply-To: <182286.patch.0133a19a3498@nixpkgs.nixlore.dev>
References: <182286@nixpkgs.nixlore.dev> <182286.patch.0133a19a3498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182286#discussion_r927152149
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fbjni/default.nix b/pkgs/development/libraries/fbjni/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "132s9c8vlx1r4zcjjsgii9n3f2fx5qxgj3yvg6hw0dzg61x07bpg";
> +  };
> +
> +  patches = [
> +    # Part of https://github.com/facebookincubator/fbjni/pull/76
> +    # fix cmake file instllation directory

```suggestion
    # fix cmake file installation directory
```
