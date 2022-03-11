From: "sagikazarmark" <sagikazarmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argocd-autopilot: init at 0.2.30
Date: Fri, 11 Mar 2022 09:32:52 +0000
Message-ID: <147388.rc824539049@nixpkgs.nixlore.dev>
In-Reply-To: <147388.rc824336860@nixpkgs.nixlore.dev>
References: <147388@nixpkgs.nixlore.dev> <147388.rc824336860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147388#discussion_r824539049
X-GitHub-Login: sagikazarmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/argocd-autopilot/default.nix b/pkgs/applications/networking/cluster/argocd-autopilot/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "argoproj-labs";
> +    repo = "argocd-autopilot";
> +    rev = "v${version}";
> +    sha256 = "sha256-UKVAitxhBXbVEwiEC9NTQNwZQlZAYUMpd8Po7XLf2UU=";
> +  };
> +
> +  vendorSha256 = "sha256-i4fBfQugkXdynLxjXSEj9mErrJ0LeUJ/dipcV5HoWxg=";

That doesn't work for me on macOS:

https://user-images.githubusercontent.com/1226384/157840607-bb4e4004-99eb-4770-9cbd-543b915c2886.png

I'd be surprised to see vendor being different on different platforms, but I guess it's not entirely impossible?
