From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spice-autorandr: init at 0.0.2
Date: Sun, 08 Oct 2023 19:01:33 +0000
Message-ID: <259784.rc1349761898@nixpkgs.nixlore.dev>
In-Reply-To: <259784.r1663532065@nixpkgs.nixlore.dev>
References: <259784@nixpkgs.nixlore.dev> <259784.r1663532065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259784#discussion_r1349761898
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/spice-autorandr/default.nix b/pkgs/applications/misc/spice-autorandr/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  name = "spice-autorandr";
> +  version = "0.0.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "seife";
> +    repo = name;
> +    rev = "0f61dc9";
> +    sha256 = "sha256-eBvzalWT3xI8+uNns0/ZyRes91ePpj0beKb8UBVqo0E=";

Can you use `hash = "...` ?
