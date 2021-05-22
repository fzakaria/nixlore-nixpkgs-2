From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] powerline-mem-segment: init at 2.4.1
Date: Sat, 22 May 2021 17:05:36 +0000
Message-ID: <123978.rc637427241@nixpkgs.nixlore.dev>
In-Reply-To: <123978.rc637408922@nixpkgs.nixlore.dev>
References: <123978@nixpkgs.nixlore.dev> <123978.rc637408922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123978#discussion_r637427241
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/powerline-mem-segment/default.nix b/pkgs/development/python-modules/powerline-mem-segment/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  version = "2.4.1";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0507zw7g449zk7dcq56adcdp71inbqfdmp6y5yk4x4j7kkp6pii9";
> +  };
> +
> +  buildInputs = [ psutil ];

Good catch, fixed
