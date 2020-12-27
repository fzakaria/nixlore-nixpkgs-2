From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] calls: 0.1.5 -> 0.2.0 with init of callaudiod and feedbackd
Date: Sun, 27 Dec 2020 00:51:28 +0000
Message-ID: <107681.rc549048102@nixpkgs.nixlore.dev>
In-Reply-To: <107681.patch.51bcc5408f04@nixpkgs.nixlore.dev>
References: <107681@nixpkgs.nixlore.dev> <107681.patch.51bcc5408f04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107681#discussion_r549048102
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/callaudiod/default.nix b/pkgs/applications/audio/callaudiod/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    rev = version;
> +    sha256 = "07k7xp5a9c4d4lq7amaj6cg6b3gsd77x9wvf7nzcf4vpaph4yiyj";
> +  };
> +
> +  nativeBuildInputs = [
> +    meson
> +    ninja
> +    pkgconfig

```suggestion
    pkg-config
```
