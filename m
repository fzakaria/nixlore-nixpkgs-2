From: "akho" <akho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xplugd: init at 1.4
Date: Sat, 24 Jul 2021 20:20:40 +0000
Message-ID: <131368.rc676040615@nixpkgs.nixlore.dev>
In-Reply-To: <131368.rc676037687@nixpkgs.nixlore.dev>
References: <131368@nixpkgs.nixlore.dev> <131368.rc676037687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131368#discussion_r676040615
X-GitHub-Login: akho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xplugd/default.nix b/pkgs/tools/X11/xplugd/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  pname = "xplugd";
> +  version = "1.4";
> +
> +  src = fetchTarball {
> +    url =
> +      "https://github.com/troglobit/xplugd/releases/download/v1.4/xplugd-1.4.tar.xz";
> +    sha256 = "1hcj5pains83gb11kr4vm58i4mfrgw7zcjh96258i3nq79xcyw93";
> +  };

Thank you for your suggestion, I've amended my PR to incorporate. Resolving
