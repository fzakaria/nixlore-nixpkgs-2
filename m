From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inputplug: init at 0.4.0
Date: Fri, 20 Aug 2021 16:13:01 +0000
Message-ID: <134949.rc693063730@nixpkgs.nixlore.dev>
In-Reply-To: <134949.patch.de85b9bb8f93@nixpkgs.nixlore.dev>
References: <134949@nixpkgs.nixlore.dev> <134949.patch.de85b9bb8f93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134949#discussion_r693063730
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/inputplug/default.nix b/pkgs/tools/X11/inputplug/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "andrewshadura";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "02pslkjrc20wjc8zr7fck9djbhyahh25xlva7pcabyp4jlh2kf8f";
> +  };
> +
> +  cargoPatches = [ ./cargo-lock.patch ];

needs a patch comment
