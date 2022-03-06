From: "wahjava" <wahjava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tubular: init at 2022.2.1
Date: Sun, 06 Mar 2022 18:29:58 +0000
Message-ID: <161538.rc820270023@nixpkgs.nixlore.dev>
In-Reply-To: <161538.rc820155113@nixpkgs.nixlore.dev>
References: <161538@nixpkgs.nixlore.dev> <161538.rc820155113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161538#discussion_r820270023
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/tubular/default.nix b/pkgs/tools/networking/tubular/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "cloudflare";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "sha256-nK+YxHFy88mEQAcPt2gGz5JwA3G99YQf5wPjsTqCavc=";
> +  };
> +
> +  vendorSha256 = null;

The dependencies are vendored (or shipped in tarball).
