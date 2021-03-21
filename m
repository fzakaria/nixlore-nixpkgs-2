From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ags: init at 3.5.0.30
Date: Sun, 21 Mar 2021 04:05:19 +0000
Message-ID: <114190.rc598217060@nixpkgs.nixlore.dev>
In-Reply-To: <114190.patch.39ceef0089a6@nixpkgs.nixlore.dev>
References: <114190@nixpkgs.nixlore.dev> <114190.patch.39ceef0089a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114190#discussion_r598217060
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/ags/default.nix b/pkgs/games/ags/default.nix
> @@ -0,0 +1,93 @@
> [...]
> +  };
> +
> +  libVorbis = fetchFromGitHub {
> +    owner = "xiph";
> +    repo = "vorbis";
> +    rev = "9eadeccdc4247127d91ac70555074239f5ce3529";
> +    sha256 = "1phdcr6mfv85g6qabq811bw9p87kdfnrvjvapsq2b8yfwdddgi0s";
> +  };

Please move those into a let in before mkDerivation.
