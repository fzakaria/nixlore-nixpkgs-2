From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluetuith: init at 0.0.3
Date: Wed, 13 Jul 2022 22:53:12 +0000
Message-ID: <181370.rc920573501@nixpkgs.nixlore.dev>
In-Reply-To: <181370.patch.84e684b7ece0@nixpkgs.nixlore.dev>
References: <181370@nixpkgs.nixlore.dev> <181370.patch.84e684b7ece0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181370#discussion_r920573501
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/bluetooth/bluetuith/default.nix b/pkgs/tools/bluetooth/bluetuith/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    owner = "darkhz";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-7JqpF9iga6RO+/r2JK0N9gjieVRUNkHhGNsfVFfKfRY=";
> +  };
> +
> +  vendorSha256 = "sha256-MsVrhEG2DOFJAXvt5rvfctGUbb3hQsBJ7cjOSzWA+bc=";
> +

```suggestion
ldflags = [ "-s" "-w" ];

```
