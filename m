From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] psst: init at 0.1.0
Date: Mon, 28 Feb 2022 13:46:36 +0000
Message-ID: <151479.rc815901875@nixpkgs.nixlore.dev>
In-Reply-To: <151479.patch.8547a003aab9@nixpkgs.nixlore.dev>
References: <151479@nixpkgs.nixlore.dev> <151479.patch.8547a003aab9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151479#discussion_r815901875
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/psst/default.nix b/pkgs/applications/audio/psst/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    repo = pname;
> +    rev = "f6eb1fe8d273af43266407d998aacac87df8c04d";
> +    sha256 = "0w939w7sdalkms63dzgq6s12hwxngbhbqy7rvnq4wyn10g8hv5y1";
> +  };
> +
> +  cargoSha256 = "1zrdd82rdshhczlyndn0g847jq0f801sj27kggyky4jxzl89p28s";
> +
> +  meta = with lib; {

meta should be last.
