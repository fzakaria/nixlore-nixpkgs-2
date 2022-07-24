From: "CaptainJawZ" <CaptainJawZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] furtherhance: init at 1.6.0
Date: Sun, 24 Jul 2022 00:54:04 +0000
Message-ID: <182405.rc928180313@nixpkgs.nixlore.dev>
In-Reply-To: <182405.rc928180192@nixpkgs.nixlore.dev>
References: <182405@nixpkgs.nixlore.dev> <182405.rc928180192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182405#discussion_r928180313
X-GitHub-Login: CaptainJawZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/furtherance/default.nix b/pkgs/applications/misc/furtherance/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    owner = "lakoliu";
> +    repo = "Furtherance";
> +    rev = "v${version}";
> +    sha256 = "GKak1P5QX9Y7bXD3E+QPCbi1Auv1mgSYKgbLz7kc3NQ=";
> +  };
> +
> +  patches = [
> +    ./gnome-post-install.patch

So in future builds, when this change is implemented on furtherance I just get rid of these lines, right?
