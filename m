From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upterm: init at 0.4.6
Date: Mon, 16 Nov 2020 20:08:53 +0000
Message-ID: <102276.rc524541585@nixpkgs.nixlore.dev>
In-Reply-To: <102276.patch.c950692360fa@nixpkgs.nixlore.dev>
References: <102276@nixpkgs.nixlore.dev> <102276.patch.c950692360fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102276#discussion_r524541585
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/upterm/default.nix b/pkgs/tools/misc/upterm/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "owenthereal";
> +    repo = "upterm";
> +    rev = "v${version}";
> +    sha256 = "1p7bwg8zlp45j5758wfbkpc95rpsa8xq0hn439bd2knrdsdadnnk";
> +  };
> +
> +  doCheck = false;

Add some comment why check disabled.
