From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soundconverter: init at 4.0.3
Date: Thu, 30 Dec 2021 21:01:25 +0000
Message-ID: <152733.rc776865305@nixpkgs.nixlore.dev>
In-Reply-To: <152733.rc776838035@nixpkgs.nixlore.dev>
References: <152733@nixpkgs.nixlore.dev> <152733.rc776838035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152733#discussion_r776865305
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/soundconverter/default.nix b/pkgs/applications/audio/soundconverter/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "https://launchpad.net/soundconverter/trunk/${version}/+download/${pname}-${version}.tar.gz";
> +    sha256 = "sha256-hzIG/4LD3705erPYvXb7uoRwF9LtKKIKB3jrhpYMsZ0=";
> +  };
> +
> +  # FIXME: Tests still fail with:
> +  # 'No GSettings schemas are installed on the system'

You  can use xvfb for that: https://github.com/NixOS/nixpkgs/blob/0e57783d3a9ff01d3ace41d9f75d84b865285746/pkgs/development/libraries/libhandy/default.nix#L103-L104
