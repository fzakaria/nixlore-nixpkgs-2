From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensbi: init at 1.0
Date: Mon, 10 Jan 2022 19:19:50 +0000
Message-ID: <154241.rc781481919@nixpkgs.nixlore.dev>
In-Reply-To: <154241.rc780916570@nixpkgs.nixlore.dev>
References: <154241@nixpkgs.nixlore.dev> <154241.rc780916570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154241#discussion_r781481919
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/opensbi/default.nix b/pkgs/misc/opensbi/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    owner = "riscv";
> +    repo = "opensbi";
> +    rev = "v${version}";
> +    sha256 = "sha256-OgzcH+RLU680qF3+lUiWFFbif6YtjIknJriGlRqcOGs=";
> +  };
> +
> +  makeFlags = [
> +    "CROSS_COMPILE=${stdenv.cc.targetPrefix}"

You are right. I've had it since 0.9 but can't remember why I added it.
