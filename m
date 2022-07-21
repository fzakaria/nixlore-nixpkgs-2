From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-decoder: init at 0.3.1
Date: Thu, 21 Jul 2022 15:33:38 +0000
Message-ID: <181560.rc926832224@nixpkgs.nixlore.dev>
In-Reply-To: <181560.patch.a9580517c3f3@nixpkgs.nixlore.dev>
References: <181560@nixpkgs.nixlore.dev> <181560.patch.a9580517c3f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181560#discussion_r926832224
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/gnome-decoder/default.nix b/pkgs/applications/graphics/gnome-decoder/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +  pname = "gnome-decoder";
> +  version = "0.3.1";
> +
> +  src = fetchFromGitLab {
> +    domain = "gitlab.gnome.org";
> +    owner = "World";
> +    repo = "decoder";
> +    rev = "${version}";

```suggestion
    rev = version;
```
